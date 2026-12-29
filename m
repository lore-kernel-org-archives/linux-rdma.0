Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543920;
	b=ja648TuvTvvDjjt61wVq3NkDCgGb6oPTzLG+tBD+pkWGm5AfpVlWmafHT8JTCE2Mfqjq
	 VuHt2MEsgqjaqsrm3AazVJHGLQoWhDkfIgJkx8gtMXtmVf3jSDkAmdSnPyz8KriWxoITM
	 49qwYm+V6DwPSfoE65WusqGzfu+Z32uePw49yWoeE1upOeMsZzG96rwhcvqOZSgW6kgio
	 AdLvUAREELgTKyrs6S2M0i1Z5psLVuHAUIZuRMsNIsvWFrhAKhnJprWYLXS9YRv83zJD5
	 WqBRHEurp4pLuxrXlN3MNdt0cxGYBcf/2XC3NULo4NsRZQw7ROY7k6u+k/+X1PfmgMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543920;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=njt85yHSruOaqsdF5YXy8MiiNyF+GHJrbSZ5hzHEz5Q=;
	b=d5nOdnJOHyZC8l8PzZC0/EQZOy+p1e32S787EMbVkCXuHUqbdbvLkQ4EdlK4j9kJBSyQ
	 w5NYOBHjWLi+x3X0HveipSrA2jMLPp2s6g16IdhPpFrEE8Socr3NG3KuVf/jG+18dTCXT
	 69xjVBq597VR/cfrskUi0/ove0hb5fAwR8InOBCe3EdvEiZZ63dJS0VabULSMrwQS+qi7
	 ewtTdUAuiLOll7FNCgld9O+2rknI61KozS8XqWLRK9UcBDRUwRne1Q20yUUDPrwH83be6
	 hhVqF9o+qZ1Sxgs+NrUVyHt/Ydk3gbHBPIbb6k15YyQFHOLrSNMBDWegbCETXVF2PRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OlHPD3SO;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5D2606A330
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5D2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OlHPD3SO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=nj
	t85yHSruOaqsdF5YXy8MiiNyF+GHJrbSZ5hzHEz5Q=; b=OlHPD3SOEe5nXJqGZT
	D6f0VQxmrXl281ijVFY+rqRkPwqx751sPOFMdrcg/qDPTqvcLDUY8OtmOTi2u5zz
	Wz0McGdf8FoNVnfP2s93yocQ0Sr/B525e987KNLQddSIp224FahLsULaZ6/vOSKE
	pdi7fu5/Wnr3IrONFFqd7w4OE=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wB3fJUhmjNr6AnIRA--.17781S3;
	Tue, 29 Dec 2026 19:31:46 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH] RDMA/ionic: Reject polling of user CQs
Date: Tue, 29 Dec 2026 11:31:45 +0000
Message-Id: <20261229113145.3637415-2-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wB3fJUhmjNr6AnIRA--.17781S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4DuFW8Zr4rWry5tFyfXrb_yoW8WF18pa
	yUXw1YkF4jqF47Kr48t3W8ZFWjv3Z5GrWkKFyqk34ru3Z5AF4Iqa4rKFyxXrW5J398C34I
	qF15Za95Cw4DC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jz7KxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QJWZGszmiLWVQAA3i

Ionic user CQs use a userspace completion ring and leave cq->q.ptr NULL. The
legacy uverbs POLL_CQ handler still dispatches to ionic_poll_cq(), which
reaches ionic_next_cqe() and dereferences that pointer. Polling a user CQ
through this command triggers a kernel NULL dereference and oops. Systems
configured to panic on oops can be brought down.

Return -EOPNOTSUPP before accessing the ring when it has no kernel mapping.
Kernel-created CQs continue through the existing polling path.

Fixes: b83c62055b6f ("RDMA/ionic: Register device ops for datapath")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: KUnit callback regression case with KASAN in QEMU; baseline faults in
        ionic_poll_cq(), patched kernel returns -EOPNOTSUPP; kernel build;
        git apply --check; scripts/checkpatch.pl --no-tree --strict.
Reproducer and logs: https://gist.github.com/shaos26/9a65fd171b164b07d6dc08df1b4e95f3

 drivers/infiniband/hw/ionic/ionic_datapath.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/ionic/ionic_datapath.c b/drivers/infiniband/hw/ionic/ionic_datapath.c
index 75f82c21cc037..4f23d9c59de06 100644
--- a/drivers/infiniband/hw/ionic/ionic_datapath.c
+++ b/drivers/infiniband/hw/ionic/ionic_datapath.c
@@ -481,6 +481,10 @@ static int ionic_poll_vcq_cq(struct ionic_ibdev *dev,
 	if (nwc < 1)
 		return 0;
 
+	/* User CQs are not mapped into the kernel. */
+	if (!cq->q.ptr)
+		return -EOPNOTSUPP;
+
 	spin_lock_irqsave(&cq->lock, irqflags);
 
 	/* poll already indicated work completions for send queue */

