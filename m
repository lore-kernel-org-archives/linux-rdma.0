Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007020;
	b=kxqPCImF/R6xSQfzzNnGRN36lU9u2R/+IesrnnXWZIhE5x91qYVokRCDJDCXBua+43sX
	 XS2RGGTpCqjMj56O5IPGUzHYW9/h8n2fw1Fmp+rNDgAqsH+/w5FoIVemW7n/05J8e305o
	 Mzz6fi7nS99Euw3QSuu8rqu5rTMvVx4kfhCyfQIWl2zH2VNROsNSIZozaEH9AXoiMvgDe
	 bVKkRz+uh9ujyvrh3nTb3ddHJpMvsf0zhw/nUQDQ4trCNwfmHUtozsMmmnHxSwQNCnCj4
	 GW04WcnvRQfkjdzBRNuelCubeqgO2YnCvBV60TMUuUfxVdNgofmaddEJPBof2j1QIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Yae2lSWtaUYi66v8fZaLG5cBCONgw69LyiqUc19sPU=;
	b=geZqjJz1dfYfdVHizrQ4lPGWZd4mUSllUIMhkHBiYHtPFPkSK8jZQNXINmvyoSY9cmYH
	 6ajFtZbEKhFyiFuOI6rdxuSzk32PPrV4y/iQaXNCWqrcbG3kTsC8ZNj2Myf3pxPc9Ty1B
	 XDYTDRHPkTwGg/b2OH6KX35ReJfGy64IXabmj1BUfVAD4oNC5GgZD61Ch+JTWa0cJCA9m
	 EYC7gtas88Te7IRYmn8r4spvm58Zca2KkT1GaJkJrmJMMFvXa/68hZeTtbY1aHUXV0HL/
	 VY/frSlTvHsR/yXbw6j5djvdCb78a3Z9sTW2fHVRCH38KXx2/4kCvO/EWBeWMysWNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbdpwk76;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600C0606A327
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 02:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbdpwk76
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1010434c88.0
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 18:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796007019; x=1796611819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yae2lSWtaUYi66v8fZaLG5cBCONgw69LyiqUc19sPU=;
        b=nbdpwk76CNjjupIFRhugZH+KKMbJnx6g8XBqLgAD9qtLn54dix5WDRH2WR3dLmMFBB
         lXQcbVbEOj+yoE/pQabI517ksR3SgiSnN65dR+l3dv1/Vxs4Y3KM8aPNjogdY5ymTEcK
         fhx9ya/wAgxLHoUHgbwwcsvaqcv+lTQaLth+Q+A+GXltvN7Ow2gDs7sU6ojoEClSEBzs
         lYJv1SUIoQBZ73whhHLKV21kHu5lkmiHTN+NYwFkCFyINFisIF4Qn45Xsucc5YDwPHgn
         ndvPgqrJ62yw5IGzijM3R6a3BEPbl6BI5zewi1SVf/7nm/vJL6tF282Gl8fLlDk5j+JN
         elnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007019; x=1796611819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yae2lSWtaUYi66v8fZaLG5cBCONgw69LyiqUc19sPU=;
        b=usQe956Sz0Unxtt6elQDCGRurevYFs+rUtR1BcL3/L29hyOgIHTUl4EeuYZku6IxFi
         pn5i+AN57/LbfbJMC+W4/qBfBc4Z5l09HmqzfrxcS+ttIBtKyHkeP1zpefFHuR5eAatR
         uJJ/XQTVOB11l79JjkP01062XcOaQpopRVGmMSYOmbldTHVOJoZ+ShCo09pNjkGzKjdx
         K+iH8ZP8NpRDdLzVkR1W88GOhWjpYOPkiLLm2LHZX8xBlIDdCVlLqY4fWn/SHkqCx8/+
         OZ3KqMIJCqUy+7MekNSSgCE6UbuRueTkV1UX9RRn4fie1r36Zks9L/Qv5bEVBnf/thQO
         23VQ==
X-Forwarded-Encrypted: i=1; AL+hErGsnfHiCoGHZvaACv0w9FXc/hf9DorIl4QnloS6+Y9KqiODaRWr1Nv/3m/XGIMNqiJRbO4QBJ8f0GcM@vger.kernel.org
X-Gm-Message-State: APuU4Z+0etgjFvy0QNIE92hekvOqFsqy/JtQqyOI98UZjPY3w0m4ALhZ
	dz6x8W1JB4dZ3V64mui7kDnBsunbzV7/pwurpdMAWkeyW06Mc6Ztr3n9
X-Gm-Gg: AZFdTZdaa4JbN/Xc6EIgnvhgcJ2txwLgpUSgpH7Xu0LUKoW1Q2lybegIlZMjle2TJ8D
	tx3Y8x14XGoKkDgneulZ+g/WX0FkcCefzcKRVy1fdkQajtonRLlwzUEIIKj/pfWm2YMusIiCx3P
	3lt/mxSNunhX+w0srTDotws52n78hLcjIrsA58WpoTsJuIxattL9etRQaWY3VQj0W1gwdAeqEJx
	z9+0tm/HVwjE/bVk3gL62/GqipN5gWCZnJqIw9ZFWoDavPoHICDrLr2c7He5sqCWvFqE0zSz5s0
	0/v1kMb8Ry9RsUe6qMRZ5Sy8re9eQ23yHRMHPBKzKb5awznxeYguhZUZ8c7iB81VtzULSfZRxYJ
	B0jQRtHJs9QyWyBICsP+bQbs5J54bF/SN5Qr6u2Kp8NlaQirNSSfupJUmELdQ5jKh0xUDoH9HnR
	uFadaC8JndGxkeupLLCghPvAF9h74rp+eIfvf6wOY+iXGWd37jvgKQ2XYz0fIMCWkRFKV3225K5
	9I/WizQznJuSe/e0Dvwdun+6polIFzOYO1S6KFLQw7MLa+iVamoptnGo2bkd6sDlyfumh3mdjLS
	rK3+ibK4eafz8MjCWJdTOtOdUqTyuQ==
X-Received: by 2002:a05:7022:2207:b0:166:b307:5855 with SMTP id a92af1059eb24-1b556688160mr45382574c88.0.1796007019406;
        Sun, 29 Nov 2026 18:50:19 -0800 (PST)
Received: from ubuntu.. ([2405:201:8026:213e:92df:cd73:a4a4:dc5a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm75682433c88.10.2026.11.29.18.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:50:18 -0800 (PST)
From: mdshahid03@gmail.com
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>
Subject: [PATCH net v2] net/mlx4: fix error propagation in mlx4_load_one()
Date: Mon, 30 Nov 2026 08:19:59 +0530
Message-ID: <20261130024959.13483-1-mdshahid03@gmail.com>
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

The return value of mlx4_check_dev_cap() is not assigned to err at
two places in mlx4_load_one().

If the helper returns an error, execution jumps to err_fw, but err
may still contain zero from the previous successful operation.

Assigning the helper's return value to err ensures that the error is
correctly propagated.

Also, return -EINVAL from mlx4_check_dev_cap() instead of using a
private error value for an invalid VF configuration.

Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/main.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index 036135df23bf..96d1e7b58fb7 100644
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
@@ -3540,7 +3537,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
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

