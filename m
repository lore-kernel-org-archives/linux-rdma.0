Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008515;
	b=vi4cckVZjCFC5t4Da65cplAOyFwfDREGFIFTrAXtzhqjBvYFKaNVwXxew/WL8fYQHPP7
	 1NDpfoiUHwKrnJAvnANUK0b4Sfz0e74ilY/3qBBEz9D0iBjTRr2++x3tqg6Qr7k5Pt8dl
	 nCTGVHkS6KAbe0hcvyoLwf8xJblp0ohgxnnO7o27a60E4LTa1c6QHCb+GQ5Ev0eEep94r
	 YUvVqmFJMogV3qgioxgtKDJD4UdGz6URODPa8aPvbT9BpgKtiperaEgmtTLUt7/wyIxC5
	 d02HzUfDb5w6qU8sjbnEHwafp9qVXGheqgNiSBtWNLJOv1miSlMeSv28OhoYDt1nkqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pHbEteKO15x1Fh74L6lCvOQT5jGgk7LDp3O1auBJKck=;
	b=3QpUaVw3hhxbc5tUubAIVRbjHWc1yk00iEBa0TA61CVTuY9Y0sNCuBdoHW62D4HpyZ1O
	 3ndyHhbYHeW58nzR8nWGt+WFtA/pKmUDAwYnej2HXkuhYSDuA+biBoiGrFdxJss5SoGvE
	 QMptDHkfUBz4wsi6b/xi+8iVC7nW8tw4RQ/nCVLX+nfcJWtjy5I01ZDImJH03L+YzMgpf
	 hKLitXzC7tZy/7Cu993vOCZ6z6KrBNiD11OBWdB8wAShNl4JxHUchSXK4bx+bhar5XMvA
	 WvAA4EJOxOPHtHJRxwGoWw5Yg2VjjAgAUZ9YFeKhfvljmaCyDlgBSRzeTjuvhkM5VLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itNRRTzJ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB730606A32A
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 03:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB730606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itNRRTzJ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38644aedba1so16777242eec.0
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 19:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008514; x=1796613314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHbEteKO15x1Fh74L6lCvOQT5jGgk7LDp3O1auBJKck=;
        b=itNRRTzJGSrftOG75yG0cA6cR9p26Afu4WtMXjC+STEwcZlVPPWcO8AXg2U3e+X4WT
         wme/VWFCVLFBjDeo7QDviv/F+uv42FLT9NPIvnq0inr21oq+4FWmEntcFncINKu49J0G
         bTs9rb/yEjcRmoy//bKUsRrksRHFqjUnL2m7EPUm0dostcUgp/undgbU2RwX/R24XjXH
         XAVL0B+k+syybzAEsusjOyXCyXxT+BBDDyrW+8JFQKSwRJEYI8bPkVKWye/PHUCrzWrV
         03BQ0Dop7DiSEKQ2sblgJx6HPyaPzbYTvswVpDCiGUvvq4B0viukLRHflLn4OoEzl5jb
         XeHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008514; x=1796613314;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHbEteKO15x1Fh74L6lCvOQT5jGgk7LDp3O1auBJKck=;
        b=OvL71iC2t+DGitFFR60wXAfAwZYcsbNISx9HTGM4HVH42H+RU0loniexaHaiNy3q5w
         XE2z40WRNulpKAg8ZERXb3dYxtkn64xM47ArcUs6qepffYtsQVXF7TBOrDNxtMPMHUP+
         pjrPMGr+HDTafhjZeYFWjjagX3TeuE35rMpXf0yanhm+zI1SBJaGyUe4yXN9u3PDdG3s
         oVC59tY/vGxfBv2hKmqiiRciHSgpmIvh120vZeLpxEraFjlYqCtFJ/UcSLNU734DRu3X
         jspuHkyWRCxSkeAz9JJpziNFoUbLX14b2vEkhf1OtKXyeV+EMK701XWZyw2FcyYHmFRB
         SYzQ==
X-Forwarded-Encrypted: i=1; AL+hErE0Lv3BQ8LawH8dmEGEEZYhp9AvHL26cOSMpnuLndN9sr51h4xuk4VrDP0jxv7DP2WCoXrShzcTka7h@vger.kernel.org
X-Gm-Message-State: APuU4Z+AoonLL1tTSL1JdDcko24lu1fISU4zh/62AY1lYc2//EIsFzT0
	uAsCGcPjTLsSwVD0TFB2vnRA9/YmbejyC9KKdDY2GhTLa2K4rnGcSqw5
X-Gm-Gg: AZFdTZeBNQkxot14P1iF/lytWmYGpXx2Unr9g7yCJX3X1cEr3OdOaEKYcZAW0o3q1gd
	X8oCKmMX37340P82Cur2c3k0HYwHty3+ZjyML+oOASUPOnkn/+nwAb0HvRTCeEzemX0/nJ6yNNp
	xEix5IwzdRJfL5972LoihhA2mhM9OR4MmUHkB6lXtZ3X2OgCq1YG867bljebnFQMPGtegBmTzKQ
	0sfDiWIaFSlwz58pm/Qgqhx0qfchtIsKvVugOOYCGp5F24FMzvzCzZK+6WDSW+nJcnUAIsV5Mo8
	lQcl+lGDiXbjZmtV5N0Snz2QYov18+ytww8I9t2wJIRxJz/VFKhP+GwpizagWn0nA7dCrpmaCCw
	bhEFjdNUiXxTDVBRIGC0q5pOd36vHKzW74hK0tF3XxKP0/v6upYtuurtHfhZT+Bj2lxO4fl2c/U
	IIlUoevl0w054JrxpOOzBYOoG6Yos0iUnyV+0PH2zyrInwJibaWnfJlV/u8l7H5QElA6Yqk/HE8
	xKRWeEJLzqw8oLSj41n66z7fglmU6nEZjKuJBDNn0vuSk/d9eLj76/q3SA4XX1YyUsOFkK3zKjT
	3MrCPT5hjA+ZjJU92lo8zR6cmKsC
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr20366949eec.5.1796008513531;
        Sun, 29 Nov 2026 19:15:13 -0800 (PST)
Received: from ubuntu.. ([2405:201:8026:213e:92df:cd73:a4a4:dc5a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm15162698eec.4.2026.11.29.19.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:15:13 -0800 (PST)
From: mdshahid03@gmail.com
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	matanb@mellanox.com,
	ogerlitz@mellanox.com,
	jackm@dev.mellanox.co.il,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>
Subject: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
Date: Mon, 30 Nov 2026 08:44:53 +0530
Message-ID: <20261130031453.15554-1-mdshahid03@gmail.com>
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

Set err to -EINVAL when SRIOV_VALID_STATE() fails in the
non-SYS_EQS path of mlx4_load_one()

Otherwise, mlx4_load_one() may return success even though
SR-IOV initialization failed.

Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of EQs and MSI-X vectors for PF/VFs")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index 036135df23bf..c3661a346c19 100644
--- a/drivers/net/ethernet/mellanox/mlx4/main.c
+++ b/drivers/net/ethernet/mellanox/mlx4/main.c
@@ -3519,6 +3519,7 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				dev->flags = dev_flags;
 				if (!SRIOV_VALID_STATE(dev->flags)) {
 					mlx4_err(dev, "Invalid SRIOV state\n");
+					err = -EINVAL;
 					goto err_sriov;
 				}
 				err = mlx4_reset(dev);
-- 
2.43.0

