Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206149;
	b=gI/qqYuRKCp4TzPrXgeEt9WbwHbyfHDhGSAXzCNds3QNFGn6HjqAwdtsT+tMhdu+7bhZ
	 nCJgIGW+UEeIGrVl6kOdKwa2xrEeSYIsEZzp+MUWxppLXNENiHpoJfUH2wECyfLG3jqdp
	 wh5FhlEIQmIOEumyOc+/X6bo1VFde7Sa3GtRolCcCPo3Uk7eFjfTNOetd2cOWucrnMuzg
	 NcN9wJG9qQ9UcZb0ohPnL9CbnByly9WYC+CJurIYDOVHAr522IKv4EkO0ec3+QOdsjKQR
	 ZZz4C3s8U8b7nBXh83K+LUoRzNn8sFQegj+dyDn1YpykmFx5R7Ll9VFnqjX8LhX5W4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding;
	bh=PYVMDLNzACQmH7LwVmy1g4T83lt/nnkPDG5yXStKtYM=;
	b=1dz2zrK1UZgxOiKlTmT8yEm1tSncZ7PUkLjGx3HsmSY2oPDiRDYIztfvhTnzclqi53n8
	 HXYclGGjxZf4hP3Wq0++DNhjMcza2F1tTMcDgPed+4TYSFd0j891kb//Ac0db0opntwjR
	 CEVVGG46CDESAzliyYTWyg7VCiGI68yA1qsICUSWM5TYknfr9sNF/ClIxI2T5KB/6kgV/
	 NtaOuEbgkw2lmEHRiTbw3Y3zo5YTjf12g6SRz/w0DnDDMYZRZS0DcI8DV/+LS9xiE/3q0
	 jIe6Hsdj642eFRkuIqJX9lJXHhimweDdrJ+lvexnoGtDxv49P4+iSnpfdNqpr/LDXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wd5QXTgd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F081606A325;
	Wed,  2 Dec 2026 10:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wd5QXTgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439CF1F0093A;
	Wed,  2 Dec 2026 10:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206149;
	bh=PYVMDLNzACQmH7LwVmy1g4T83lt/nnkPDG5yXStKtYM=;
	h=From:To:Cc:Subject:Date;
	b=Wd5QXTgdRYInFQH/k5edHtlUX63STOF1rrzYXrm8vgDliVtMqTmqMI3BRZHb3ATYr
	 k02DjM77OdfvqokVItijo0x1YItgx2AyBlAP1CAcGHY78FA8ZplfdcjCWAXTNamE1P
	 aQ81xZnjxLAyYTAPFPym81Ntrwc/nzUDEQ82LHOwDCgpy/T2H2z+Xc45m8IQVr7CWo
	 4T+y9jLQuK/8esF5aQ6eFva6ZyG5OcDPrquvVDN1eLZCFHiPQvQjP1RKmN+3TG4iHj
	 HWOztUF4CERzHWzdjAdO+lTLdbEcak8+Bn1XH0aOQd0M9yDIsADMD/RYTdmM81cxYr
	 eT3xuZts40Ifw==
From: Leon Romanovsky <leon@kernel.org>
To: linux-rdma@vger.kernel.org,
	Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	"Nikhil P. Rao" <nikhil.rao@amd.com>,
	Arun Kumar Prakash <ArunKumar.Prakash@amd.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next] RDMA/ionic: Revert the admin queue timeout increase
Date: Wed,  2 Dec 2026 12:09:02 +0200
Message-ID: <20261202-b4-ionic-revert-admin-timeout-v1-1-78e2e5bca44b@nvidia.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261201-b4-ionic-revert-admin-timeout-9d93c430db66
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

This reverts commit f3085f053e5e616e301190dc41c8c19afb953038.

The RDMA change raised IONIC_ADMIN_TIMEOUT from two to five seconds.
In linux-next this conflicts with net-next commit 54b7ae13fea9
("RDMA/ionic: Use the ionic command timeout for the admin queue"),
which removes IONIC_ADMIN_TIMEOUT and uses the device command timeout.
That timeout already defaults to five seconds.

Drop the redundant RDMA change so linux-next can take the watchdog
implementation from net-next without a conflict in ionic_admin.c.

Link: https://lore.kernel.org/all/aw2ZzMlBrkJvRd-G@sirena.org.uk/
Link: https://lore.kernel.org/all/80ec6718-608e-4d50-9d57-931be204737f@amd.com/
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/infiniband/hw/ionic/ionic_admin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_admin.c b/drivers/infiniband/hw/ionic/ionic_admin.c
index 859893568538..0ccd869ad8e6 100644
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@ -19,7 +19,7 @@
 #define IONIC_ADMIN_BUSY_RETRY_MS	1
 
 /* admin queue will be considered failed if a command takes longer */
-#define IONIC_ADMIN_TIMEOUT	(HZ * 5)
+#define IONIC_ADMIN_TIMEOUT	(HZ * 2)
 #define IONIC_ADMIN_WARN	(HZ / 8)
 
 /* will poll for admin cq to tolerate and report from missed event */

---
base-commit: a8671ee9bde18105775c2307bc71b0933bd24ed4
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-next
change-id: 20261201-b4-ionic-revert-admin-timeout-9d93c430db66

Best regards,
--  
Leon Romanovsky <leonro@nvidia.com>

