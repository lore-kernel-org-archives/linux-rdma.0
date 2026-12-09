Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782738;
	b=mzawzShYPPfOI/ClfDWN4ORhsa2P/Gq7YPAQKxbndqzv1LFy+1NYLYEmNKoVW61c//rT
	 l8uVVdfX92vNL0CkwLkfNea7yWG4O7UNoRN8euFBX5eSt5ok2RiLBSRWy5E4SmJG8gSyE
	 GJBdpZwUzJyKx+RZxqvCcfYZeFg0CobUDPpHS4jglcbrFPFH9jvGrt8Jzh73+sslAWcvT
	 lnEng5N8Jwj26+uVjRWVtwenk3zO4/bQ4LAJtv6h6Z6HhHZF3MLeH8n02oP7IWEeIOGIh
	 RmqNken6BpukxYQ4I/3+cVS0Y01+eGiJFXMTo4FkkWxL5FZBzo8TELMvqVGfrIE1PsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B9GuQMifNnUnh3g5YkWDmm9USYoIV5YcMpLA0VLpuzw=;
	b=ATLzT6L4GtIeFa076FOpyMPQpC5vOoleX2vXFP7Jt9pXz9QdbS168xj+p6tdszkp3eOp
	 MZmOe6LH57gzY3soY1wgewWGlxqT62QdT0AF7MsfbwF8m4awJnd1mcMvpdtQlbMy39pjD
	 5tcsY9b6EFpaNQYKIMUaYJ7qnSEzD++hOcF4X0Z/JWgKbuYpiWQ/Y5fxfK4iTGIKUJImx
	 p95X+ZUy5HoR4RDQjaLTptgs/aIZQikVZSwzRUo26lzYUEc9eyIDAjGmsgCFr5R2rwMP9
	 giqXUU3p9rKG1AcrobRy5L6s/ECjmpGPar2XI2G/ScqWSl8YNTK3xK6rl48bLwzXSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kg0DkDHz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EC1606A320
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 02:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EC1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kg0DkDHz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so934157eec.1
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 18:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782737; x=1797387537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9GuQMifNnUnh3g5YkWDmm9USYoIV5YcMpLA0VLpuzw=;
        b=Kg0DkDHz4MRrgyotKhlpADx3MZxCTbaVFd6ZS0xZ7jSvmu+S9xXHg5mwHK4comUIPa
         a8Qr0NoeivK9kGJwcCGbGnlEWAaL3yzkETTt/3Gw6qDDIoqGMt155EM0kKsqIpOyQBWB
         lXzbpBAYSHfv/wy1dF87x5n3gapo5+AIhAjalvSXOK+oT0m8rRTnhOTzXlDuy+/UXLRf
         BEZe9KVmAwmkGiqARs/kEoyfIaCiiWRt9xxL3WV/pKlHLDMCJ3Bwm/fBCqondCkiOScB
         Khda9uV1IkQJl7zaXWUSx2cAX2Bifk/lTL8a/kkvArsQDE4lnizndseHVkGy+JG+bksW
         9u6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782737; x=1797387537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9GuQMifNnUnh3g5YkWDmm9USYoIV5YcMpLA0VLpuzw=;
        b=Iro7tA6pxwzo2cUEIZwSTeYK5U8arQ30/2xhebUhBcAdZuRc/UxgIt76GFuavaQT32
         omcjYnysa0zbGRr1SHXW7dBBKgXhH2ij+Rzs+xi1d9i3LqGQ8tYcFdj2g+rFQ2WSHYYa
         wsGvql83IeXPspJdPeFNC8aLcecOO+YahbFUBVuv35m9nQbM5ghZ0kOrhYusKrhKWt6E
         O4Ktz36LaUpPH/DHOq/r31l61xsHEM2GeITQQOyrxl8Y86P7VsMB0f1EftassB+ViwPC
         jJ7t9DlHnyXEOP0RwxkD4pIdN2L1Obh5652ZbA3MZjvLfQF2Ay4UHOhITOw68OFnbYW9
         B/0Q==
X-Forwarded-Encrypted: i=1; AL+hErFnRFbCquldeDeMVRpVpPq0TvLYJo59A+35xhGl+tb9XtPOIDnqMp0x6J0kGtK1oHL/G/e2/Zy4WJPT@vger.kernel.org
X-Gm-Message-State: AB4q+uHqzlpBtVb1MQbKdnIdfF9T4vyrMAhjKqbxGGEQrEy+wKc85/CV
	QKVqWGCAhYgyXdqGB1Hm27Ocam/IuNoitGDRNapcEY1M6hdRP3+4PrdR
X-Gm-Gg: AZFdTZe2SXZy8HXuCOeUiU4F1OrN23z3IUvJ1fW2eYHnpYUfb4C+YosvrM8tVCxxXUS
	/8zQouJCcvtHJQYtNXW3tdUJEIkqiEFlF1+/yT3nk7nXCMaBQkI1JBZ9Z9VJiqqSmlHQaqbc91f
	WuPGEyUeZ7UI+DHM5n+10L7wp28Z4U5T09UL/RFZKAVsVn8Ni+5veXUG0OyWp93MGPdTMBpX/UD
	p5sz24yKkj1FyRRKntTHCUeV+nKGJSxuSFiBriPPEggXJQFmc4jmJpw0IsR0PyHg5ZqMElVpNrK
	Mzz7l+x7WVp1/jovYmm5FMSOq4JyavcExhyY4Vxf8CsGszZwU+vTKXuMB2M6Xp5/y+ZvxfSuleP
	JXTLfbPSqnBsiNXjIB03qZ8Gd5fePCNmObbk9Pn2Vsbb6nIEhojUJgCxzW9V9wDAsM0OcyQ2HWz
	t1wYpwACLnWyNfaBND6wqnR2maxmdnFWMJGrR9EhkJj4/48xpY5ftXF/f3mlRk8mcwMOxvN2TQb
	DJ8iogxPIRjZ0gnt2tiUmKgkKqu8FTB29BOCIoLXpMHt7ylZi1zp4dAKTSe7HA4luT+VJ77NHWV
	KOYCsFr/C+ULzgCRURn9vsTv4zXf
X-Received: by 2002:a05:7300:8247:b0:387:307c:faa2 with SMTP id 5a478bee46e88-389bc3b8b01mr1300273eec.38.1796782736942;
        Tue, 08 Dec 2026 18:18:56 -0800 (PST)
Received: from ubuntu.. ([2405:201:8026:213e:d3b7:c0af:e2f2:3d92])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm2923067eec.27.2026.12.08.18.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:18:56 -0800 (PST)
From: mdshahid03@gmail.com
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>,
	stable+noautosel@kernel.org
Subject: [PATCH net-next] net/mlx4: fix error propagation in mlx4_load_one()
Date: Wed,  9 Dec 2026 07:48:36 +0530
Message-ID: <20261209021836.8543-1-mdshahid03@gmail.com>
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

From: Mohammad Shahid <mdshahid03@gmail.com>

Several error paths in mlx4_load_one() can jump to cleanup
labels without setting err to failuare value.

When mlx4_check_dev_cap() rejects a VF configuration, its
return value is not propagated at two call sites. As a result
err can remain zero even though device initialization is
being aborted.

Similarly, When SRIOV_VALID_STATE() fails in the non-SYS_EQS
path mlx4_load_one() jumps to err_sriov without setting err.

Propagate the return value from mlx4_check_dev_cap() at both
call and set err to -EINVAL when SR-IOV state validation fails.

Discovery:
-The original missing error propagation was reported by
Clang Static Analyzer.
-Follow-up Sashiko analysis identified
additional error paths in mlx4_load_one() with the same issue

Testing:
-Ran Clang static Analyzer on the mlx4 driver. No warning
directly identified the modified error-propagation sites.
-mlx4 source compilation with LLVM succeeded.

-Hardware testing of the legacy SR-IOV error paths was
not performed.

Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of EQs and MSI-X vectors for PF/VFs")
Cc: stable+noautosel@kernel.org # untested fix to unlikely driver error path

Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/main.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index 036135df23bf..32920f7a72a1 100644
--- a/drivers/net/ethernet/mellanox/mlx4/main.c
+++ b/drivers/net/ethernet/mellanox/mlx4/main.c
@@ -3331,10 +3331,6 @@ static u64 mlx4_enable_sriov(struct mlx4_dev *dev, struct pci_dev *pdev,
 	return dev_flags & ~MLX4_FLAG_MASTER;
 }
 
-enum {
-	MLX4_DEV_CAP_CHECK_NUM_VFS_ABOVE_64 = -1,
-};
-
 static int mlx4_check_dev_cap(struct mlx4_dev *dev, struct mlx4_dev_cap *dev_cap,
 			      int *nvfs)
 {
@@ -3344,7 +3340,7 @@ static int mlx4_check_dev_cap(struct mlx4_dev *dev, struct mlx4_dev_cap *dev_cap
 	    requested_vfs >= 64) {
 		mlx4_err(dev, "Requested %d VFs, but FW does not support more than 64\n",
 			 requested_vfs);
-		return MLX4_DEV_CAP_CHECK_NUM_VFS_ABOVE_64;
+		return -EINVAL;
 	}
 	return 0;
 }
@@ -3505,7 +3501,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				goto err_fw;
 			}
 
-			if (mlx4_check_dev_cap(dev, dev_cap, nvfs))
+			err = mlx4_check_dev_cap(dev, dev_cap, nvfs);
+			if (err)
 				goto err_fw;
 
 			if (!(dev_cap->flags2 & MLX4_DEV_CAP_FLAG2_SYS_EQS)) {
@@ -3519,6 +3516,7 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				dev->flags = dev_flags;
 				if (!SRIOV_VALID_STATE(dev->flags)) {
 					mlx4_err(dev, "Invalid SRIOV state\n");
+					err = -EINVAL;
 					goto err_sriov;
 				}
 				err = mlx4_reset(dev);
@@ -3540,7 +3538,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				goto err_fw;
 			}
 
-			if (mlx4_check_dev_cap(dev, dev_cap, nvfs))
+			err = mlx4_check_dev_cap(dev, dev_cap, nvfs);
+			if (err)
 				goto err_fw;
 		}
 	}
-- 
2.43.0

