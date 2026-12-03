Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298961;
	b=UEtDolaGeKL58XmrP5Ym+ADWBgeihYJNNzJ93pEdG1JmwkXc/Nh7NJ5oXomUTrqWJEYI
	 jRgTua8vqN14MnbnHn9wY0HcIVBJwWVnbo2Fu2r9WQysWWdrXuQJeKri8wiottwEB5UhA
	 luZj79aOGhgnWNZmA2nQ5dcPBgQFc7I18SIrC2ZRMgsnWUKcpFSGZtwmjRJ80+YrMgU/4
	 Q3Nw24sN7McNXpkO3xFTbNf//uW4GfQDDXy8kDanhOnfC9BQG6nB7PyfmSsQCfVguLZrq
	 bJI/Z0lXnpnWRlv5zOR8MKbUpvl5nhRLZuFXQWApFYKkymuJcL/i0j4YXp+fS34UyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298961;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=RF+g1sLb8S3EqKibhJ56rlCub562pLc+yLRtkm0QC7k=;
	b=AgVkETVer2siMvGr3I5LOuNn0xpq58A/K2f+irhZJNs17gs69OPCwvQe6zOm8pN77ePY
	 jhbgwVflJqwXgNs2BsFVcbuYeSsnc/STgbnLLI+eWcMF/J6DYKogzhg/wNKQTt1ch3kR4
	 EQ6jWnFTqOnVm8Qc982KWty2EVry5R8I9elTugx/B+oT3PoWn2iFXFz1n8XL7ybVrPDlN
	 /F1F5dx615yJBFjc7DpNApyPC08Ol31qlRlqm4lvKuvuW/NVj9Q86ODfYQZHePK91dWYo
	 7BDF9f5oMr0pZzL/3XvPXes+tkIWYMG1Ax5X90A56WV1l7vAjAdaan2wsJr11Nv6S1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bfQEbTUC;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C189606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 11:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C189606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bfQEbTUC
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fb4b7b6;
	Thu, 3 Dec 2026 19:55:54 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: haris.iqbal@ionos.com,
	jinpu.wang@ionos.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: danil.kipnis@cloud.ionos.com,
	linux-rdma@vger.kernel.org
Subject: [PATCH] RDMA/rtrs-srv: Fix potential session use-after-free on sysfs failure
Date: Thu,  3 Dec 2026 19:55:53 +0800
Message-ID: <20261203115553.2318954-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa23bc2d56703a1kunm3915ee2b5cf5e6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSx4eVk1OHRhLSB5CGUxLH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bfQEbTUCbNp1qH4xo+yh3948ckEpBPTosvzQrBQsgDqMFe2HYyCwPPLYj9eUbOy3pcjEz1EpYec4L2SgCYBONf2FYKBA0NKB4vpFrUbtIZc5qPopa0Hryg2x1HViycQ2/QJQQSA1S/W3ge7vXJo/9/ZfAGK06uYUGQuTzvqKhro=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=RF+g1sLb8S3EqKibhJ56rlCub562pLc+yLRtkm0QC7k=;
	h=date:mime-version:subject:message-id:from;

Sysfs setup can drop the session device reference on failure before
process_info_req() has acquired the path reference. This can free the
session while cleanup still holds its mutex and needs the session.

Acquire each path reference when its root-folder setup succeeds, and
roll back dev_ref on failure without dropping the session-owned initial
reference. Release path references after unlocking the session mutex.

Fixes: 91b11610af8d ("RDMA/rtrs: server: sysfs interface functions")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv-sysfs.c | 17 ++++++++++-------
 drivers/infiniband/ulp/rtrs/rtrs-srv.c       |  1 -
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv-sysfs.c b/drivers/infiniband/ulp/rtrs/rtrs-srv-sysfs.c
index 9dd9141c86a5..938082369b15 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv-sysfs.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv-sysfs.c
@@ -162,12 +162,12 @@ static int rtrs_srv_create_once_sysfs_root_folders(struct rtrs_srv_path *srv_pat
 		/*
 		 * Device needs to be registered only on the first session
 		 */
-		goto unlock;
+		goto get_ref;
 	}
 	srv->dev.class = &rtrs_dev_class;
 	err = dev_set_name(&srv->dev, "%s", srv_path->s.sessname);
 	if (err)
-		goto unlock;
+		goto dec_ref;
 
 	/*
 	 * Suppress user space notification until
@@ -177,19 +177,22 @@ static int rtrs_srv_create_once_sysfs_root_folders(struct rtrs_srv_path *srv_pat
 	err = device_add(&srv->dev);
 	if (err) {
 		pr_err("device_add(): %pe\n", ERR_PTR(err));
-		put_device(&srv->dev);
-		goto unlock;
+		goto dec_ref;
 	}
 	srv->kobj_paths = kobject_create_and_add("paths", &srv->dev.kobj);
 	if (!srv->kobj_paths) {
 		err = -ENOMEM;
 		pr_err("kobject_create_and_add(): %pe\n", ERR_PTR(err));
 		device_del(&srv->dev);
-		put_device(&srv->dev);
-		goto unlock;
+		goto dec_ref;
 	}
 	dev_set_uevent_suppress(&srv->dev, false);
 	kobject_uevent(&srv->dev.kobj, KOBJ_ADD);
+get_ref:
+	get_device(&srv->dev);
+	goto unlock;
+dec_ref:
+	srv->dev_ref--;
 unlock:
 	mutex_unlock(&srv->paths_mutex);
 
@@ -208,8 +211,8 @@ rtrs_srv_destroy_once_sysfs_root_folders(struct rtrs_srv_path *srv_path)
 		device_del(&srv->dev);
 		put_device(&srv->dev);
 	} else {
-		put_device(&srv->dev);
 		mutex_unlock(&srv->paths_mutex);
+		put_device(&srv->dev);
 	}
 }
 
diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
index 5314599d29fe..d9e09a1c4ed7 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -879,7 +879,6 @@ static int process_info_req(struct rtrs_srv_con *con,
 	if (err)
 		goto iu_free;
 	kobject_get(&srv_path->kobj);
-	get_device(&srv_path->srv->dev);
 	err = rtrs_srv_change_state(srv_path, RTRS_SRV_CONNECTED);
 	if (!err) {
 		rtrs_err(s, "rtrs_srv_change_state() failed\n");

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

