Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434339;
	b=RiOk6l4PGuESQ8T4eQVCQgXla9yB6+jJtQbwW8d49sXk1ky5AcybGG3GyO9sbxCTnt1T
	 cwYYA6VCYajgM3mLsN028XguUkaI30FYmrBz3rhHLjapETETkAEt2R6mI68i+JIkvavZB
	 nEBPZQFDe6Sjuqb+bQDJDQEp3EDQUqWzl6vyex4TumSFoSxydpePOihS6D6paTDMG3zTX
	 frT4DFjI2FPvzPaQo5Kii7Gd3eGg9sFhOoVPIgrq50zMBK1FT25jIPCbjW7+XjTD7BPzX
	 FeGQGbWhficYNQRSpMKCm2Shj0+itgFA63xGX81hTTNBcIgBBjxdsNav6uKjttLV+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
	b=BwSSTsXT6VJV74R1SXs2kV8PsR+Tl+aaBg91XgfM2ga2CE9yE7VdOSetdtn70r/64fbd
	 o68h1FKfz7sr7KyYED977R4MdietJrdBHanC3tB1HW6X7ISqc3JL0aWQs35NCqafoFIq2
	 +c745x6vgRSzRL2hje+SzuRBO2dKz7N7uHi0b2s0UOlr4gKCnonUwvMLphxI+tBCvUvVy
	 dME6WcterJYHb8Bp619fEjt8SXRyRXWhB9Fvw2fxD5TYoVB+0+ix4b5Ei/h3wPySutEzh
	 Gw3SdNpc696lMaau6Uno1a9Sf8aHOGRQUY+bBFzFbOXRWAnTrg2ds/+Xiur9pbnsjKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0I9gh71/";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C60606A324
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C60606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0I9gh71/
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so939371a12.0
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 07:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434338; x=1798039138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=0I9gh71/VhwGQ/fbD0QGP/RsWAhvQ4o2efETwmrZlol3DASBkZSixDW7HsEAgyGoLs
         zf8e7Xzm+ECeBIJGB3ijReUGewe2rZELgpQHECeHA8ja9s8BvcMxlBkShu1I58tcMVb0
         3Q2DRVicBqq47+7u8A28LkT+2oWTSb75Eh7FoYcABI1SMTxHb3EkiRWwvoOs4coXYoZW
         dzpWAQ9ecBlwk0Mg4Ryot3GFVSQHexVA4Bf2jNcNfPrkXj0HXEP9UKO8qHz+1RGgXz7l
         Vyb3ZFb2nUZlGzVHbwqP96A1636WkFQMiVlHQQPsq8iQEHl9rtk4mrY4ZtYy3T9xoN0p
         DVxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434338; x=1798039138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=PfBgrDJ22IR3aO5hOPFgsDodDvF2PwgLjII5gRBU8C1S72bK4JDbkB1XIfHX4y0+7c
         jCzwY0FIBpWpQ31bzKrd6jDp39f+FMa8FAHe26z97HqP0/k0cbhrewDySUT76P4EJMPE
         avo5wxdwMXJjgnKKoI1Z85ZOUDXvhq3+rNNYBJp0pqAWGwGAbQ1BaUn1npRpKyL8cxww
         pP9s+f4Pli054ys6eRryNWYYdvnyXcRk+M33/x3UQ8hTX/tbZ0C6vSpYg6MAaW5vN5iG
         rSy6aYihWfJbJemYrTqy2xgD1wF/UgpKYVrVzy25fcnGdx81mpFWrQQdeNd73KNozGYE
         HTQQ==
X-Forwarded-Encrypted: i=1; AL+hErFiqUYgin7tM4CX6DH3ezDcTkYcOj36wCXGJHL545sEcwY5PpsZwQQAAel3Bw1npmSBUbhqf8WMs3VC@vger.kernel.org
X-Gm-Message-State: AB4q+uEL698PbLW6S/wnnuuuHtC5jwhNKTyIq5w89V4Xzfhm1ZnUFkKT
	hja9Mwb88UWa2wf290+7i+06BBvR8AKEpble9XF4cr/ZJcczF07dhKZw
X-Gm-Gg: AZFdTZefbhpjVIT/jbtoeGZt3jwIs0P/Fu8fdm94jcMd8yYW/PMZS166QopPThOSv+B
	JDWVvRODxVqR+HaoG4kNjAmqZydLbqvPk+ovFIOPKuOfusNdc4K382NANBwbnn3Q35hvGLsYosO
	WGF1YSp2GbWguxdKdBaKHmfE0aYHpkP8aDbEU2/UV2r7J3SkvjKIUCy/1iVDnWOKWWCU7i2rsKh
	v2SfZDHZGUvoVU2fjdMMuuo2x27o29uB9KFHzlznDfDZogAOfjdKjHAM4+61DG4mUBbwueFetxK
	sY4GU9vq3HBe4j18dqTUgfNoot0yQc9k0cb9Zui2ZQ7iUSj5Ks0YvH1KFpsWO36NJ7j3b1IdKw4
	w33bZZslXghmp+lxXTlY4+6EjTm5vIO///RGjSzoNoPqrPr8rPh5qSCoskP2UlN59jfu81MPTlR
	D7wfURRM+3LtaVHCsx9WcZrbC+pp4QQodXg/wiS2jUjSvZnlYgACF+zKJw/d3wxnqFZDy+JRbWi
	kRnE0sWCMNmfTqeZp1dKI0TpWl6g4RC/IMv0fy/oK0KzMRo2wGNWiyZBtNbkT/oM0M2bZZWhf4r
	Tl5HtPLuYbkYi5Je+BtahnWz1Ex0TSXlpOw+z+SVrKX3Ql8rHgME8OcWSfphu0gUx+dBx/0dTx+
	MMAt67Y4mrrt90SHgbhVLwV/94Q==
X-Received: by 2002:a05:6a21:3282:b0:426:a12c:c3b9 with SMTP id adf61e73a8af0-4282da30cc9mr2653868637.9.1797434338187;
        Wed, 16 Dec 2026 07:18:58 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:57 -0800 (PST)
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
Subject: [RFC net 4/4] net: macvlan: Check netlink credentials for bc_queue_len
Date: Wed, 16 Dec 2026 23:18:16 +0800
Message-ID: <20261216151816.29692-5-samsun1006219@gmail.com>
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

macvlan_validate() rejects an IFLA_MACVLAN_BC_QUEUE_LEN above the
default unless capable(CAP_NET_ADMIN) in the initial user namespace.
The validate callback has no request skb parameter, and
capable() only tests the sender and does not check the socket
creator's credentials.

Move the check into the newlink and changelink paths, where the request
skb is available. Use netlink_capable() to check the socket creator
for implicit-destination messages. In-kernel creation without an
skb keeps the capable() fallback.

The rtnetlink entry points have the request skb, although validate()
does not receive it. Invalid attributes are rejected by validate()
before the new permission check, so a malformed request can now
return -EINVAL instead of -EPERM. This patch depends on the
preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 1a930d5734b7 ("macvlan: require init-userns CAP_NET_ADMIN to raise bc_queue_len")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/macvlan.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index b0509b352d32..76165c8be4b7 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -1353,15 +1353,6 @@ static int macvlan_validate(struct nlattr *tb[], struct nlattr *data[],
 	if (!data)
 		return 0;
 
-	if (data[IFLA_MACVLAN_BC_QUEUE_LEN] &&
-	    nla_get_u32(data[IFLA_MACVLAN_BC_QUEUE_LEN]) >
-			MACVLAN_DEFAULT_BC_QUEUE_LEN &&
-	    !capable(CAP_NET_ADMIN)) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_MACVLAN_BC_QUEUE_LEN],
-				    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
-		return -EPERM;
-	}
-
 	if (data[IFLA_MACVLAN_FLAGS] &&
 	    nla_get_u16(data[IFLA_MACVLAN_FLAGS]) & ~(MACVLAN_FLAG_NOPROMISC |
 						      MACVLAN_FLAG_NODST))
@@ -1482,6 +1473,23 @@ static int macvlan_changelink_sources(struct macvlan_dev *vlan, u32 mode,
 	return 0;
 }
 
+static int macvlan_check_bc_queue_len(const struct sk_buff *skb,
+				      struct nlattr *data[],
+				      struct netlink_ext_ack *extack)
+{
+	struct nlattr *attr = data ? data[IFLA_MACVLAN_BC_QUEUE_LEN] : NULL;
+
+	if (!attr || nla_get_u32(attr) <= MACVLAN_DEFAULT_BC_QUEUE_LEN)
+		return 0;
+
+	if (skb ? netlink_capable(skb, CAP_NET_ADMIN) : capable(CAP_NET_ADMIN))
+		return 0;
+
+	NL_SET_ERR_MSG_ATTR(extack, attr,
+			    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
+	return -EPERM;
+}
+
 int macvlan_common_newlink(struct net_device *dev,
 			   struct rtnl_newlink_params *params,
 			   struct netlink_ext_ack *extack)
@@ -1496,6 +1504,10 @@ int macvlan_common_newlink(struct net_device *dev,
 	int macmode;
 	int err;
 
+	err = macvlan_check_bc_queue_len(params->skb, data, extack);
+	if (err)
+		return err;
+
 	if (!tb[IFLA_LINK])
 		return -EINVAL;
 
@@ -1653,6 +1665,10 @@ static int macvlan_changelink(const struct sk_buff *skb,
 	enum macvlan_macaddr_mode macmode;
 	int ret;
 
+	ret = macvlan_check_bc_queue_len(skb, data, extack);
+	if (ret)
+		return ret;
+
 	if (data &&
 	    (data[IFLA_MACVLAN_BC_QUEUE_LEN] || data[IFLA_MACVLAN_BC_CUTOFF]) &&
 	    !rtnl_dev_link_net_capable(skb, dev, dev_net(vlan->lowerdev))) {
