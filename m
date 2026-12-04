Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400558;
	b=J1FNHltl4iuL2C50+eit3yERjgUMR+5pGIqBwsUJO8aMRPItFMVeICjb+OeoBLHpc90d
	 pmQWafdKzIuyd+OKbbY6Jw0VbpXK2i1Xdlq9XoChOpBj7FwkV89G+Fmw8pHXUzjy2mJkr
	 ZZlBa62N6TzrJkxFXnP7isahFzoF5dVPffJyMa3GAkvThRiYk1DhK9rrxO6GrLrplbDAB
	 oS/YKvGnmTEo5otLDzFB5itM5e6PiJ2XWmAF8cl996MgQs5cO+Or2gBmSLkZ0+SnUVK63
	 N7xK0Xf/hoPM9LO+eyYwMoTt9o/KxIDJoKbBbvL2aJ4k4c+5tP8cpqN1Tqn0BE6HSXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400558;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
	b=gFBJNnZ1hA7/BwVqIS66X9GN8FucMnuBAJf+dHiOOwmuk3TcHJkUf1YShq53u/X3U9KM
	 R8ixWSEzl0iXdXMJ7m15xmbd2BWvuk9xKZ+bbUHzOiqc47BiR2CzPOEouIoHNmDPutMbI
	 kybfEOwPXEim+NoNRtOyzp1OlI0CzDZ7B0nEB+WEIsRqIUC9qFjEFzsr+6P0SwqkDlDfM
	 vXl5pWZMmjV/z9rtJ1TcDVPRcKpaaoSIpEYMC0HEKAag7zNRT++r4G0jp2FjoTHKLDGIm
	 g8LuszMiKTg4knwrJPzsFfheTyjk6JxAj16thYYVAvU+3UT3NfvD9gqF+M2tPKjeTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TpItrkL3;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC64606A683
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 16:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC64606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TpItrkL3
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386ab9ab619so1788696eec.1
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 08:09:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400552; x=1797005352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
        b=EFkzib5voxWOI7j3veXMVbqpbimT2eVVuOrtQGai1AbSZLyFhBR2g0sdiPpq+4jxot
         Los87o6o6bXofvKZZxA2xI7vVZOPnGcXgxmoN/fKv/C1ciWGOcMt7K6pJ3wxHraEnhcQ
         rV3B3Dylu7pPez538+FrqhuHZADWm1OlIrrkeCEkbEOXRoQLazrve2MbDUREGpYqCkfI
         disED0Gs0ZVm3FGhBkVohSzF5sj3OIU7RBnTu5BGduhH+/bS0I7Htg3vvMUWpAWedoqJ
         zynZd8r/NExVWy3aF6fmMKs6vlaAjznjtpi5ilNDOehxwwnAWEikEDn0YkJaPrG6BjP3
         peHg==
X-Forwarded-Encrypted: i=1; AL+hErEOqJwQ0LHJR4wE0dF4B4zRwsMYz2qO7avgpaUZQMdvMl6JUBQ/hHBNZnfNrlVDSgrdFSW/CVMZTCmc@vger.kernel.org
X-Gm-Message-State: AB4q+uE9HyZsWdez1SEaPZIisg+wPxpI0WrCuJXJly3icI3oW8GLSeXD
	3GiSVHnnj+9Kq6gx2qE0xWYO2aCmvMLSiShyOsF96nnfQyc/0cS/a65IcaiXBIkJoJcplsmx4jA
	Gw+f6Zk3xH5lXzSt1q8osIxcvI9ACndChA+W2PYgECa7CVWhy3utVZLebcdyYutVBDj7mKXhRfo
	Xs9Ef6kGpd+KCZ3eOt8npjFG93Lc1I9bjUbe2k6xl+e1S649TH74AXSQzRENx+GmqSoqeoMWO4d
	AFfe9osYjiztcVS4w==
X-Gm-Gg: AZFdTZfYChpEY9M7RZ/R1Uv3gs8cLoKUZH0wQ7og4hqQOZiOZlV33xzr2AHOmERW5VO
	HNOHMuoSV/b7IpM7A58MYNJ3kjXch9n6a1ny8EKlnJ+4LfPtUTPZ4mo6qUCTJLc6VkQ+5bYF0Mo
	7PDdUQdcVvPJ6nASKIAY2Vy19DUxlIBRd9HtmM5MQLtT2Za1Uw/2is9t7TWBBISq9uSg0bxXM05
	HkgEwgN0qD/9kfbkMIreOqBfwJhwyHaOFPoeNGu7FhCuWZWe7YgXzYu4Hvm+hlezz+k6YG9He1l
	RQAlw7gKNrpcyUkSLK2CAetOVUq68FWP7u0+tZ6YiOome/HqSnmnlHM6PA4GEv7q2ylp6ca4gtf
	llztleYhW12dkIjtOYN2IXuHaWCLZCKRHGc5+Je8a2k+Ibhd+QY/cPcVq+g94XEPrU7OIXzCDYy
	NkCjNYlvhhNFpPFRLW8cNMXhJkTIOKu4L6IA==
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr2966750eec.13.1796400551452;
        Fri, 04 Dec 2026 08:09:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875207ce05sm372705eec.1.2026.12.04.08.09.11
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:09:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so222595385a.0
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 08:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400550; x=1797005350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
        b=TpItrkL3HlBiMuMQ55SIIcDJPNiBaLDGMJ9ZC9/1Sr2VrniuLutwF3N0FreHiuIOZA
         3SM0wE5nZaPghmD4QGsmRWSB/OK2E1dcJUa99Nq7c4BQnb0d1Wbl/ISwWGssjJvwYfb7
         0OIHnoYwwSorynK1Jh3ORamNRtDRfZ5Qppn6Y=
X-Forwarded-Encrypted: i=1; AL+hErH/cUGWtXK5wWBQ4uq0A8DIfEAZWVcdSAZ4X0Ir5hUDH4WcjplSntfl/EmD/28pN9os/HjsVtf9Nbbs@vger.kernel.org
X-Received: by 2002:a05:620a:2788:b0:949:5c62:e785 with SMTP id af79cd13be357-94a8279b5c5mr386586885a.21.1796400550283;
        Fri, 04 Dec 2026 08:09:10 -0800 (PST)
X-Received: by 2002:a05:690e:bc1:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67f6a41b3a4mr1371098d50.14.1796400080531;
        Fri, 04 Dec 2026 08:01:20 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:19 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 01/13] bnge: Keep the RoCE MSI-X minimum for the MPC vector
Date: Fri,  4 Dec 2026 07:47:53 -0800
Message-ID: <20261204155249.1002019-2-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204155249.1002019-1-siva.kallam@broadcom.com>
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The RoCE driver needs three MSI-X vectors at minimum: one for the AEQ
(CREQ), one for the MPC channel and at least one completion vector.
BNGE_MIN_ROCE_CP_RINGS still assumes two, and the default RoCE MSI-X
count is num_online_cpus() + 1 with no lower bound. A 1-CPU function
therefore gets two vectors and bng_re fails to probe.

Raise BNGE_MIN_ROCE_CP_RINGS to 3, and use it as the lower bound of
the default RoCE MSI-X count.

Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.h |  2 +-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.c | 11 ++++++++++-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.h |  2 +-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
index 13cb9289f5b8..c05782c2c79a 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
@@ -6,7 +6,7 @@
 
 #include <linux/auxiliary_bus.h>
 
-#define BNGE_MIN_ROCE_CP_RINGS	2
+#define BNGE_MIN_ROCE_CP_RINGS	3
 #define BNGE_MIN_ROCE_STAT_CTXS	1
 
 #define BNGE_MAX_ROCE_MSIX	64
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index 82895c236ff6..7efff2740012 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -54,8 +54,17 @@ static unsigned int bnge_get_max_func_cp_rings(struct bnge_dev *bd)
 static int bnge_aux_get_dflt_msix(struct bnge_dev *bd)
 {
 	int roce_msix = BNGE_MAX_ROCE_MSIX;
+	int roce_msix_min;
 
-	return min_t(int, roce_msix, num_online_cpus() + 1);
+	/*
+	 * One vector per CPU plus one for the CREQ, but never fewer than
+	 * the RoCE minimum, which also covers the MPC vector and one
+	 * completion vector.
+	 */
+	roce_msix_min = max_t(int, BNGE_MIN_ROCE_CP_RINGS,
+			      num_online_cpus() + 1);
+
+	return min_t(int, roce_msix, roce_msix_min);
 }
 
 u16 bnge_aux_get_msix(struct bnge_dev *bd)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index c0b6992d7f82..03caff0a8bc7 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -88,7 +88,7 @@ bnge_adjust_pow_two(u32 total_ent, u16 ent_per_blk)
 }
 
 #define BNGE_MAX_ROCE_MSIX		64
-#define BNGE_MIN_ROCE_CP_RINGS		2
+#define BNGE_MIN_ROCE_CP_RINGS		3
 #define BNGE_MIN_ROCE_STAT_CTXS		1
 
 #endif /* _BNGE_RESC_H_ */
-- 
2.43.5

