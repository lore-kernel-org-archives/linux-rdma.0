Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434332;
	b=1yrFZhf/x33ERI6V+rVF0hjgqhBrDnw/att6OqL+8OtNwfY3r436gWfOd6kRO/IErP2V
	 t6/pst1Z4i82zUppVi7i3XkuHIbtNJgS3I3ENQga7XachXKRHrgfTEPF8Wu3oNi9atlhW
	 c8Yc7Q5/cZe/wN+ScmZjYpnQyQzH4S/ggDIQdcZfzBgiaRmuBIQHKNoXIIlhOTqKF1hnj
	 mKXkqMwP9VB5KB+KCeS5cD4IB9GHsnzO/K6axGLFsJ5ieCJNnR2uRdv50ci0RwTrRycUz
	 4ncxWQzi/1iOFCBsTxJa5Df8pYqvnw8ElVzA4OAQiSqRK4/UW9mSMsbdEBWlNWpu7CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
	b=iGpFXl3SUZTw3OpsKMxSXinWbfzdRCdbKprsUpNgTlma5N41860N0G5jsjZ9jn0p6Gul
	 xXX6fJGLwQHJhaU0of0G4Sr5ESgIjrYJq+PDXGMvcCWKnpUXiTWXhCP8zzkdKDqee6ngo
	 o1MRiw1sCVwBc01yWnPGP1H/Mpo13IbWsxrn2kg6PIvSKtS6dm3KBMUAJn1VmC/t43rEZ
	 ZcWAfrb3cx8G4txkyZ1LMsw+zCCCkvnRHjmsc/dtYvR/sfcwMuzcemjo4OF5oyAt3SMS4
	 sIqO5U8yD4GeOrtu5bjH5srsZMRa0hzED6mnSDXzhMMNufR+Vq+XUWP8PrXAkIB92+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B164606A320
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B164606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so939298a12.0
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 07:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434331; x=1798039131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=ah9nnHFKOgqJwkwyGHJv1i1v+R2IHhqoQu04xU24hS3tguBI7fF1178r6Hw8dI2+dv
         BQgfWJ8K6EAMp1dTA86JfywxR4MnAyC5HEzB6IR9L8LfWAUvlFLfXRQFTTOH0LuxnIzY
         RWsQl4J8ShgJyi+H+Yl9g5l74qW/Uo3QaIZom1ujWGcSf8NIQ/0MHDFK6jcxYO3B6L84
         voGmxcoQjNMDdDilOQr8/N/rgFLr6qaw0rDVaocOWZdsO8lIH+/2FAfFnXhwfLpgkK14
         5fjbsh+k9Ttxv+Aq7e1GfgnpniNEiy1EoT1txr7X2CUuWowesr+nVcQmpSnQHxNw63Hv
         ZO7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434331; x=1798039131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=LcgBK0vtJGw3nwjvRVPdIEbnQWgeuzmeAnNwHS71lGvChzJrg/dHWVLzHhd+aIpyXa
         nmIicNcn5TfKjVFkN2pzlunVtVMg0B//e5hAY6X8y8+jDmuweT7VYCnChtEqULaKoGHS
         Uxv11+ZulfppkzAsr8jfJ/4HSO7QtDBQNY+HJQ5QvNi923vK8/W0+/8XYO8ux/H/XkdO
         zRqo4J9yIfzmQZvGQEE5SMphYL/Zyvo2sBJRpPMsqhJ39LEoi/TFFeQjw/J+tvKUCwCh
         1nug3NICRUQngEkO9teVzaAg17YtsY6wPY4i8vyijULPWmc3FzAZDrKfFMhMI8wOP5Ht
         zs9Q==
X-Forwarded-Encrypted: i=1; AL+hErGAq+ntIDHPwHpL1G/aWJXI/mW0dUgAlHujD8GCc6hNVisCZVTsaU33wtU7v8PzW8RgjB9lMdiJyytM@vger.kernel.org
X-Gm-Message-State: AB4q+uGtvjlf2kwNItEm02BIdAMWJf+1NApCN5MatK+Dd5Q9RCwn+Zn0
	LcETWSiYvQfMrUvrnP/CGG4bRqPS+pedQZZxicQIMuh5Sy0aV40v0qmz
X-Gm-Gg: AZFdTZePdBRlqBZVSCWbKJXd8mqhyZf9tP9WfkI91fmdKSDMBfgvAnOV7aU4niY/Uvl
	3AxdHqiJy1LcDLUGZcBKtataB623ksO0pS0STyCb7Gv3ZldNEEdekOoMonUNLRBjBwSZjcIuvjS
	GoDjFMvl1yITjB6/xTBWr9NsUTJ0JtxsK7FzLwdvX1UFHK3+y6gz2OWh/Hz/HTXx6TJN7dOIg+n
	bB7TjpQ15CoWvyJSZ7f/QjZIvQxVSa8+EISCAaGE/XM41g/yVtjNGKzZxGVUdJxedBu69FQzaGo
	pxSUyCsgsDdlb1ehQGmjDuyT9xE4GcpYY++VdCVQqahfqwZ0fMSIthufIlOf+hsmvNmhhP174WK
	34UyhhlE9iIqlznP9AE1+/lh1w2vc5PamHfWyByQ2sE3KVPoHVGEkCeQXWOuTDNHqwY4cg0nDAf
	M88FBeknt2RL2ng3v8TUbJvsVp8PSmVyeXOI3rkFW9mJ7uM7Tnx7atuUp/i324Kped+Omfyy9mr
	v4bqe+UKOzDCseAurFv6jxzA/vpeZEzCdHS/TIJcJzyE7UEl0316/uNtNN8UNSurIMuJx3S+qNj
	AeJ+7mcWqfXofvtiwlHaiSQNSRku4g5tgEPLiGc07ajzhD8D06Xs/7Ba648XHo8AlgTVlyh3bt5
	xPYW0
X-Received: by 2002:a05:6a21:e101:b0:425:9228:aea0 with SMTP id adf61e73a8af0-4282fffedaamr2960239637.38.1797434330725;
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 3/4] net: ipvlan: Check netlink credentials for cross-netns lower devices
Date: Wed, 16 Dec 2026 23:18:15 +0800
Message-ID: <20261216151816.29692-4-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

ipvlan_nl_changelink() and ipvlan_link_new() check CAP_NET_ADMIN in the
lower device's netns with ns_capable(), which only tests the sender.  A
request sent on a socket opened by an unprivileged process in its own
user namespace can therefore change an ipvlan whose real lower device
lives in another netns.

Use rtnl_dev_link_net_capable() with the request skb so the socket
creator is checked as well for implicit-destination messages.

When the device and lower device are in the same netns, the helper
uses the existing upper rtnetlink authorization. This patch
depends on both preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 7cc9f7003a96 ("ipvlan: disallow userns cap_net_admin to change global mode/flags")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ipvlan/ipvlan_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 6197d431d71e..9691c5dae156 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -507,7 +507,7 @@ static int ipvlan_nl_changelink(const struct sk_buff *skb,
 
 	if (!data)
 		return 0;
-	if (!ns_capable(dev_net(ipvlan->phy_dev)->user_ns, CAP_NET_ADMIN))
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(ipvlan->phy_dev)))
 		return -EPERM;
 
 	if (data[IFLA_IPVLAN_MODE]) {
@@ -613,7 +613,7 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 		struct ipvl_dev *tmp = netdev_priv(phy_dev);
 
 		phy_dev = tmp->phy_dev;
-		if (!ns_capable(dev_net(phy_dev)->user_ns, CAP_NET_ADMIN))
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(phy_dev)))
 			return -EPERM;
 	} else if (!netif_is_ipvlan_port(phy_dev)) {
 		/* Exit early if the underlying link is invalid or busy */
