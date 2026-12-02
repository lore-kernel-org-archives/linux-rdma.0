Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796215187;
	b=G4ZBaziLuzDbEZITVv8Grj4Q/feJkyGoYNMJNMVChGtGu/32VQiSmCtqB/R2xrbfwaLo
	 H49KynskQ1sLbdlcp5SLOmiSxmMHYycBnfXzoAGFD6iDhH16eriKcrMLa+sdJy6ysLOI6
	 PE8mYCr57mS2gvHamtuHj+Mu89sZ4ec0x/sEj4DJmqo0TaqB5h4tHCUkIUv0FLdCeEkM8
	 1/G62e3ujlJn5zzZVWcQEc1qRYTNBQSs5l9m2ZAOeQGidRx3TkIsIJrGc81lgpCNZivhv
	 sM0Wht9bI14SdmMpZ9+7tuUf6C/hkz6U6yswXbnpz1U88vABPXjX1c4IuOIIsJrqn/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215187;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=pN93vZHF6chDSpl4+Nr9bfLGtUPZZTWhIZms9QGISF4=;
	b=K8HZIv+93bPMwo8f40mhgelh8UOCiD0wiKInisvtju3421JmrVczYG0suMVw7s4CWQn1
	 c+Bgr43clJqTnCevNPg37Fp6l0vAUajGH6gZtec/ItRr2jqhsOVYbVDdpPJEuC9F1RvQj
	 WWlEd9qNhk2a/czoefXCOySsQY6v5ZYRhBaolImpv5Q3C7U2rriKZL5upMo9L5Qg63BWW
	 yR7+QbWj5KxCk86tZEm67K+EsFK3G6wQkSy6Nkj36R66nLaHRkLFg0yTa7aeaPkuiLK+b
	 V18iZH/XmcYYN5sHdVIdxKr/zY3ilMZRBpoudGtGKoFm8E8ZM+aySW+6q5Y1au2jH+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyVn2e9T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47207606A323
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 12:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyVn2e9T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796215186;
	b=a5+pRqP7On7vsuRoGWbwRiTOkfgHq5A4iALphdLDUAAoq0OWnAEh9xaD2EtGRfKmB6ZU
	 FKx0occiDSH0nNCse7bpsK+KbF6CzvDtdTL5oY79ChOPBsLO9xS0fWvKal0OZEOEGx/Sh
	 O+qLW3HBBDWPx6r/Wrjx/OkJonvwqGS6U1HI7RA2N8H86LoflR5rib+JWawVXunV9P7KT
	 o86+3tDdgW3MRioBH1q5/vdOPaJRggrOr+SamvlfrHSKcpUpKzbl3wzi/clR6ZRuKt/Ym
	 Fg9+nP81ohwvc8r67PUF8bh2//RBW3GKUZqi94titu1gq3GO79303hscdKZ2Nf8CX1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796215186;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=pN93vZHF6chDSpl4+Nr9bfLGtUPZZTWhIZms9QGISF4=;
	b=bbeyt2DRIBXauvr3L34PySV2QrFFetKMP6/7894+/JxUCJ32tpWc7oscIWTJU/C5ZGc7
	 mvwM9yvaVuFBVdzxd/LJNhuR7I7MrL+G25CfisE1csTFC8ZyGsk78I1aRUirIgmAH/dnE
	 vwkl44FgPT4w78q9P18UXTAz5HbNaB2Z3Chkh1pRnkiOtFdFKi2MKo7L58fTnupzX+72Q
	 BEEdeIqc0t1qwcW8xjqqNIu+1Q22r0RfXMHxodtGyhrCZ7dbRZebjeusdHh+QzhebXeF3
	 jiD+6/pza1hTTh5gU60hyxPMOIXxrz1MnhluasFIpGbyrxgfgRxXr/GYETHNU7W6T3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 583281F00896;
	Wed,  2 Dec 2026 12:39:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796215186;
	bh=pN93vZHF6chDSpl4+Nr9bfLGtUPZZTWhIZms9QGISF4=;
	h=From:Date:Subject:To:Cc;
	b=WyVn2e9T6AJ87GXuMvhxSA9Kj10OZQM+hzCWnih1gC/wS2Je6FjYWGSYnu1GHqU1Y
	 AiUhqGvbJ3Zi9biWbq5XTrRgeA2xn4qavSzAS+Z6EZp67F106JsTE8Yw949van9iWZ
	 VnXx4lU2t3jY/DiGfdRUX9i8TEwVJD+hY9GBl0H1LMVA9nGO+R77k0/aKpG47gVX07
	 Pm5Sr+UAmPew0eMJpKOnScRf2rcWWL5XcuduRKcc1CbKDzfj3rAQEo7hY2LWkx9ugM
	 f/wRJaMA0J6N3o7uzqvQapu88y8tqfN+0mRd6oe8gXYHaIcSxKIGHWequGitmr15Ng
	 MonoL7uFRzr3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D91594F3A0;
	Wed,  2 Dec 2026 12:39:45 +0000 (UTC)
From: Joel Granados <joel.granados@kernel.org>
Date: Wed, 02 Dec 2026 13:39:44 +0100
Subject: [PATCH] net: Const qualify {ucma,iwcm}_ctl_table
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-master-v1-1-2b721acc04fc@kernel.org>
X-B4-Tracking: v=1; b=H4sIAI8REGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbm1hcklqka5KWmmJhaZxobGmaqARUXFCUmpZZATYoOra2FgCnKG4
 GWAAAAA==
X-Change-ID: 20261202-master-4fed893a395a
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, Joel Granados <joel.granados@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1938;
 i=joel.granados@kernel.org; h=from:subject:message-id;
 bh=yw4Z3SAuUCNDYUZo/5B1GLFOLNQpTCiZSn2Nwj+tNCU=;
 b=owJ4nAHtARL+kA0DAAoBupfNUreWQU8ByyZiAGsQEZD4VpvMbyOGNtsa2nZFCscLfArDfpCgk
 QoohY9dvpBjMYkBswQAAQoAHRYhBK5HCVcl5jElzssnkLqXzVK3lkFPBQJrEBGQAAoJELqXzVK3
 lkFP4VEL/3l4zT4P+tuLyd5rqpPDuH+ElNYGNiJ3CMaR8nyXp3rAI1TP756ScAy52vReguLPQb2
 MLy1RWaYtP15hzQDyFOyPOtebkfZz+BQfeC72xo6H7rInFwCkGVadwmzQOio2uNLAiWXIDpCSa5
 48BaMfsIYfsxj5p/QUBHXrxo/k0nl04cPMEE6T/bJVQK+q7Tb4Fihtt66xMUCb/98DDjgoEdKfQ
 pauZdEJPrLf5b9CTLlByR8gyfh3ApIj1MLHMq+hzPidI44fafX5+PVPPXw65KKEDse3W8vhGzaV
 vrjhjv0EJSoEFvNK7i1DK8AdDPTlimSko7DgRIiTMhdYVLqc5+qJvvKo+s0MH+rb823OnmQWCqn
 DYeP17zB+8JVj8bqir0AcFfBlzkfXPZ1SCbDd5L3ev6k8lFTPbHYk06K3pXnRuVLojOw/KHkNYn
 Vkvji+KTv2rcNZ4OltldsyWFBvc19+JrjZlIu5TnMNHmM686LcYT4VVFrpz+fc/STIalEtpEeD8
 3Y=
X-Developer-Key: i=joel.granados@kernel.org; a=openpgp;
 fpr=F1F8E46D30F0F6C4A45FF4465895FAAC338C6E77
X-Endpoint-Received: by B4 Relay for joel.granados@kernel.org/default with
 auth_id=239

Const qualify {ucma,iwcm}_ctl_table arrays. Commit ef6cb145e216 ("net:
enforce net sysctl registration") allows the ctl_table array to be
const. This is part of the bigger effort to const qualify the ctl_table
arrays that started with commit 1751f872cc97f ("treewide: const qualify
ctl_tables where applicable").

Const qualifying {ucma,iwcm}_ctl_tables avoids unwanted modification
of ctl_table entries as everything resides in .rodata.

Signed-off-by: Joel Granados <joel.granados@kernel.org>
---
 drivers/infiniband/core/iwcm.c | 2 +-
 drivers/infiniband/core/ucma.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/iwcm.c b/drivers/infiniband/core/iwcm.c
index 4b05867dad895afcd70fcd7a63fe678c738906e8..6eaa84bd6c44247c37ee25c3cced67487cd6088c 100644
--- a/drivers/infiniband/core/iwcm.c
+++ b/drivers/infiniband/core/iwcm.c
@@ -102,7 +102,7 @@ struct iwcm_work {
 static unsigned int default_backlog = 256;
 
 static struct ctl_table_header *iwcm_ctl_table_hdr;
-static struct ctl_table iwcm_ctl_table[] = {
+static const struct ctl_table iwcm_ctl_table[] = {
 	{
 		.procname	= "default_backlog",
 		.data		= &default_backlog,
diff --git a/drivers/infiniband/core/ucma.c b/drivers/infiniband/core/ucma.c
index a15182f7a7c5baec5e0738a229b1665c20433980..7dbee95f3bc201a64d29809e63e92de132a7db0f 100644
--- a/drivers/infiniband/core/ucma.c
+++ b/drivers/infiniband/core/ucma.c
@@ -63,7 +63,7 @@ MODULE_LICENSE("Dual BSD/GPL");
 static unsigned int max_backlog = 1024;
 
 static struct ctl_table_header *ucma_ctl_table_hdr;
-static struct ctl_table ucma_ctl_table[] = {
+static const struct ctl_table ucma_ctl_table[] = {
 	{
 		.procname	= "max_backlog",
 		.data		= &max_backlog,

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261202-master-4fed893a395a

Best regards,
-- 
Joel Granados <joel.granados@kernel.org>


