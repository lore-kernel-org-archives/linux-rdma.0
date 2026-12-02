Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209443;
	b=hnARYHd24IspT7iniQqqMHqW4L0l52Raji8hj8KX8jI96XfYapesIy1GYaXVY/NpK7xW
	 UXnobDmHLlWPwh/wVfvtHKY39rn6S7ATP0peJgM7IXCldX7IrELK9ZOmc9RkaWInUutGE
	 sI9kVPp+xWa0A8pxZCkqXc17aZhjdNfIjrkbPzHe5EQ3BNSNgA2XJypwxSJCbXzxtktMY
	 xs+kItnMC2TJbTpJtbcrMH8KAkBsrdQt8ewt0TwMX/4HS84BR5RQxz4msktzGhezQCbn6
	 8geYlfweAhbk3TSr+ULadrgUyiioYCUJx6uAm/YDURdUd/FeQPJJSovaoRSNdhvg0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209443;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GLpiY/wQaVVy+FbVhs5GQ/ssVRFnHhrC9K1NDAvyRDI=;
	b=5XyCoaF0BuXIqlnRYKi2ocm42dIKK5Y5reQunKnZKulf8Bp2/0Ir//1/V1crGT8lip95
	 8c4y+voODzIDuIIiVEGonxPBHEWZILG71x+83C3OBfuINJ8nbZdsqeLbDZoVsYEKUcKXi
	 vi6b6r7keGsQjmhv8zbKYEsZvS/4jflA2yVbnD/Qdqxvjl1pJr3OyIdj2cJ5TFSvnOXVI
	 VXEaSz2tyfBJz232ITVJ6dbA551Fa6IssIrNUIeBRSbVIzUGiDpYRXoranaKENW5pBz2d
	 W796ZdLTs51ftFWVOuH5iRUfdh0p0t3cyA3ndta34msmLXzdbIQpqsTU1+Ud4IGLtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cyq5xQUO;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EA3606A33A;
	Wed,  2 Dec 2026 11:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59EA3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cyq5xQUO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=GL
	piY/wQaVVy+FbVhs5GQ/ssVRFnHhrC9K1NDAvyRDI=; b=cyq5xQUOwuswdmbO5J
	gqmhoxUzlzJFohEAtX8mn83LTxOqre+kNjpppPaH+bwzrwbKFlVvmELbcnjzOxd2
	sir0Fk7RLZVU88ktecVREvqpzLD1bvIOVGII7W4LSk/hio+h0d7ZVUtffir5r/47
	Cd6nBFI4hjxX5FL417AFJ7IHA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCHBI0C+w9rp8XzJQ--.27043S2;
	Wed, 02 Dec 2026 19:03:30 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Nelson Escobar <neescoba@cisco.com>,
	Satish Kharat <satishkh@cisco.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/usnic: drop redundant kobject_get() in usnic_ib_sysfs_register_usdev()
Date: Wed,  2 Dec 2026 19:03:28 +0800
Message-ID: <20261202110328.1641413-1-zihengw03@163.com>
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
X-CM-TRANSID:PygvCgCHBI0C+w9rp8XzJQ--.27043S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw4kGFy8CFWDXrW7uryrtFb_yoW8Cr1kpF
	W8GFWjvFWDGr4jqw4kAa4j9a4j93Z7A34Dua909a4xuw4jqrWUXrnYvr93KFWqqF93Aw47
	XF1UtFn09ryfWF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jm4E_UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gKd7WsP+wIVrQAA35

usnic_ib_sysfs_register_usdev() takes an explicit reference on
&us_ibdev->ib_dev.dev.kobj before calling kobject_create_and_add("qpn",
&us_ibdev->ib_dev.dev.kobj). However, kobject_create_and_add() already
takes a reference on the parent kobject (and releases it when qpn_kobj is
cleaned up), while usnic_ib_sysfs_unregister_usdev() only calls
kobject_put(us_ibdev->qpn_kobj). The extra reference on
&us_ibdev->ib_dev.dev.kobj is therefore leaked on every successful
registration, preventing ib_dev release on unregister.

Remove the redundant kobject_get() and its error-path kobject_put().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: e3cf00d0a87f ("IB/usnic: Add Cisco VIC low-level hardware driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/infiniband/hw/usnic/usnic_ib_sysfs.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c b/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c
index fdb63a8fb..3f3326444 100644
--- a/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c
+++ b/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c
@@ -252,13 +252,10 @@ static struct kobj_type usnic_ib_qpn_type = {
 int usnic_ib_sysfs_register_usdev(struct usnic_ib_dev *us_ibdev)
 {
 	/* create kernel object for looking at individual QPs */
-	kobject_get(&us_ibdev->ib_dev.dev.kobj);
 	us_ibdev->qpn_kobj = kobject_create_and_add("qpn",
 			&us_ibdev->ib_dev.dev.kobj);
-	if (us_ibdev->qpn_kobj == NULL) {
-		kobject_put(&us_ibdev->ib_dev.dev.kobj);
+	if (!us_ibdev->qpn_kobj)
 		return -ENOMEM;
-	}
 
 	return 0;
 }

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

