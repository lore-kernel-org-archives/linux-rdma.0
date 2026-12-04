Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.2.5.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380424;
	b=DQTGYOsJUi2aaWb7q0ocEYKcf/j0a8MqzE4HEe2Ktwza38ROMY7R9tIMBEavyUsk+ajR
	 WHr4C2nteFKul+/nn35/o8SnJruRnP89n2XAokB8eWAlk7uCaDC7UatzTU5r+l3HRievH
	 ZJSaOhnVDhsqzSYedj7GLWq4k2VrVfVhQqQZ27ymYwcBoYzvZyOu48hSn2lKjLIaR4l3u
	 ogZi/WGRydoYx9bYtVRntu/T4eBy5Z0p7zQAGYbL73BuQtJwu6TVmdJA+EMAIkwUcR68s
	 0Hf/5GI0XX7Amr/wxJbFUdNqxBVBdOmS90VCLVVr7/oPUGjUgUXbg90FFvth0JvSJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380424;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5xAp8c0O33QIcF01eEvkRBQoDZ76leIWwTnxi6uS42Q=;
	b=f6ln58kHHTezifS2582zrG8rLulKEhUYEdQSDS0Sd4yWac4hMbiyMsbUl99GgyyHX1Ww
	 vdoKmGFvt5AalJqiMPiEOWL2hNGgO8oUdk3koxEfs93lRG+fROHKiqjVjYvyQvu61ZwRH
	 RJrRd2GKSMKcWFmHb0SF0JWP/tQhj+Vh9TcC3C2WTvcQhIwiVyQzU43yse3CPzUWI3qgu
	 HjofCUmhDMb66NyAs8Uqtty2ofg/Rn0GVY5dXveoIbjwSdYpInOjPHuexH+6PkU8IUN9F
	 6SYWI4JCkrXUmpQ/yymnGxeRJzCaIHbizjIbnocmm1zktKVLMHVgNN02yMEHcZlLpLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=student.uni-tuebingen.de;
	spf=pass smtp.mailfrom=student.uni-tuebingen.de;
	dkim=pass header.d=uni-tuebingen.de header.i=@uni-tuebingen.de header.a=rsa-sha256 header.s=20211202prod header.b=pAHfelmo;
	arc=none smtp.remote-ip=134.2.5.213
Received: from mx03.uni-tuebingen.de (mx03.uni-tuebingen.de [134.2.5.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A7F606A333
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 10:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A7F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=student.uni-tuebingen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=student.uni-tuebingen.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uni-tuebingen.de header.i=@uni-tuebingen.de header.a=rsa-sha256 header.s=20211202prod header.b=pAHfelmo
Received: from localhost.localdomain (unknown [IPv6:2001:7c0:30c0:d701::af3])
	by mx03.uni-tuebingen.de (Postfix) with ESMTPSA id 90EE120CA5DA;
	Fri,  4 Dec 2026 11:33:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx03.uni-tuebingen.de 90EE120CA5DA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uni-tuebingen.de;
	s=20211202prod; t=1796380421;
	bh=5xAp8c0O33QIcF01eEvkRBQoDZ76leIWwTnxi6uS42Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pAHfelmoHdHdzxmbo79/f4vOM8Q8uhydu+hx8fRQpQVF7OCNApqBOVaNafYJxnZBe
	 aAC1pdyutYtcUURXsLKYey2iwIAJu4NEZvLbDbKYvCuCckx+7ND6LmXzSrm3Zm/9/Z
	 sdL4ZtgimiG8P8qQ9iZSU67zxEkoY1Yn85XaFwY5sV9Pg6mLeNwDKCGXI0p5iDohhs
	 0JG77hoOM774KwVWWHoZBDA7ePrmNIH89utVrK23BIr6mK4GFqVHpOA1D6fXTWHaRj
	 Nnh2I1CBVGWrUPwnijb65u0RFazZ/pwZBuv2J9DRyIUyyVTUIpBdcdE6Q+VcC1Wcee
	 aKh9GMIZn7NlQ==
From: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
To: linux-rdma@vger.kernel.org
Cc: Jason Gunthorpe <jgg@nvidia.com>,
	Vlad Dumitrescu <vdumitrescu@nvidia.com>
Subject: [PATCH rdma-core 2/2] rdma_topo: Ignore VPD that cannot be read
Date: Fri,  4 Dec 2026 11:31:24 +0100
Message-ID: <20261204103124.55569-3-dezhen.lu@student.uni-tuebingen.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204103124.55569-1-dezhen.lu@student.uni-tuebingen.de>
References: <20261204103124.55569-1-dezhen.lu@student.uni-tuebingen.de>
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

A PCI device can have the VPD capability while the kernel cannot access
its VPD. Reading the sysfs vpd file then fails, for example with ENODEV
when no valid VPD is found or ETIMEDOUT when the device does not
complete the access. rdma_topo reads this file for every PCI device, so
one such device, even if unrelated to the topology, makes the tool exit
with an OSError traceback.

Treat such a device like one without VPD. A ConnectX function that needs
its VPD for the DMA topology is still reported by the V3 UUID checks.

Fixes: e97c7dcab37f ("rdma_topo: Store unparsed device data separately")
Assisted-by: Claude:claude-sonnet-5-5 <noreply@anthropic.com>
Signed-off-by: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
---
 kernel-boot/rdma_topo | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel-boot/rdma_topo b/kernel-boot/rdma_topo
index 293b4d2a..89dda62c 100755
--- a/kernel-boot/rdma_topo
+++ b/kernel-boot/rdma_topo
@@ -165,6 +165,13 @@ class SysfsDevice(object):
                 raise CommandError(
                     f"Cannot read sysfs path: {e.filename}. Are you root?"
                 )
+            except OSError:
+                if k != "vpd":
+                    raise
+                # A device can have the VPD capability but no VPD that the
+                # kernel can access, e.g. ENODEV for a missing VPD EEPROM.
+                # Treat it like a device without VPD.
+                self.data[k] = None
 
     @classmethod
     def from_dict(cls, data: Dict[str, Any]) -> SysfsDevice:
-- 
2.50.1 (Apple Git-155)

