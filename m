Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589367;
	b=jLG+7bU1tA26AkAwtlgOzHoOyZnmg7L+sHsDk94EQai3FEb3bcmTrcQUYVNaS5WVxQX7
	 oVfxetRbuJ+t8BdVhfpnrxxeUFYvRmGXxrr3bBTW7hWZXrKUBb6npzrg9XIWkHZzc7CZB
	 sfPTNtR595NVAFenR7fdfG304lnnFYfMAxeFOiFLzyuTqVtPycBWfGz1h81MMkPk6Dow4
	 TeCvdWukiTwxsMSpPmtyasHB2jjCgGdkRFdRVABSHsYCcvcvKNHpq9md4xaup9j+g7o3p
	 IMWBNepULZJD7GIv8RD2ZeJQTmps4aw07iwfA3HKhDsrSzHubFd4tYNotP/97JrBziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
	b=LA1bl427bb02/XHz01RRHSAi/n2VUoZu9voDdLfT0OVNS386C/ZakvN31RhCbIql2sg+
	 LgP0xIcVh7KWYkpFlT8/cVN4hhkmBdkAf0Arv82SpQNfhQ03rRP9agVFwy7IIa0PLnbZY
	 h4h75G65AF6j4zGkDFTXkKKClHdId/ywWZbrnDSmhsrmvZmUbSIn7sngqirb8Wl6yUMs0
	 DRNioB9eCEq2fpI7J/WDjkn0+HLnSdRe8EvgEcbounW7V2y6Suh4uWOdMotDo/N1tIos5
	 p4Harld77cB2Jsqt2S/HJ2AbNmxRSP+q3PmazHhEoHe5kr7obG3MoK+Kwi43Og7yrIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FF2606A336
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 10:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FF2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso526874a12.0
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589365; x=1798194165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=NIJjcBSgVPROLY0hymsY4wHNay0R+0uhP4fNkdirLJeiV/UcGOszkd1qG49pIIwTe7
         N/ZQSpQPCrPaeh8DGvgSN/RBVSomqZKb/NLeRQ4DRFJbjrfQzHooI7Kk0IPnmpsZ3/l7
         UmV5PD4/nJ333b8AmcMKkLTajLQenk/E3UCkQ2KjA8+/N9aMFcpqvNCP9aInwkF9b8Ll
         u3jRSJG4yBuHsU6JkCYT3jzw7dGf7xD7ooyYKhQP/HHrakonGzVPEN6bhYH8w5RIAEPt
         DyIilLpsQgHv0n12h8RaFwe+1fxXU+PvcQZXNLo+KAFjFJEUzErK3PozlXI/jMklRo7l
         u+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589365; x=1798194165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=af+yGN3D839unUWwqk5YVvDDUZq4crPBOvuNj3cBOOwBmbAyFLxMAVo8wgZNFSltf+
         rxXL57Wlu9uqmSfl/bf/hvIIh6jlb0BviGYDkxzSm9zLIYazSr6Hby/jMOyn9WgnYJ2b
         5XCq4VwfTC/veML68ArYrE05QOhSK5IPDcUuWW6uioK7vkfnYeFXbJ3dZjvyEoaPsE9a
         JPNThzrZzi8MA1eLAAeliXF5KiljhYUrUDovPLrQ7GtWoTBWcnv0/ZOUgQLjH056trbL
         m5reNn4RFVt/zgG0kFGC4kPp386rr8Ec+tH4Qq1rKVoIbqmJ9JqqXkoLnVsGkyR4bvGU
         p22A==
X-Forwarded-Encrypted: i=1; AL+hErH9mn4qQ9XdFnJctZ798j5e5hdYHtgQo4q95UTWxm+LekETbAx17agqQtaeq92hLfOBk8jyqPyTONsJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHBqMpCIz6rNDU7YbNUZJrFlI7EthAxoSLdP+l6BaR0Fj0XRecY
	sVaBIs/K2Lm5UibMzDU+P1oqdxFrXZplsDMnAKBKyt/RCUmRrUr9XAV87lqKlVNFqQ==
X-Gm-Gg: AZFdTZdma/uMOWOLk/bNLNyw4vAYT/cOrRZQqSM4mdOb78yu9KmrShSXInqP5rci6BO
	bup4soyl6+/HyRPCE3blLkkiadb4vVbtZcHBtJDyl53uABEjunXj04Z1LkbgnrecL318ip+GPfy
	kPjnPjb3eDPidgE0OtI9Z75NhJ1SR6ik4Ped9XjKx3DVsDQwQJCtgVYr0tcPlnFPr4QzxcMyiJT
	VgvBpamIrSM161Kk+HH7myE7Ze8s74CC3+M21XvRDN9XSKdfY4DYmeQnPF7JHlZ+IMS98e4g4yB
	0oKLMD08W6rdVSgvWhErB9nsU+EJHY/uVNLwps35Eg1Jo8GW2p+T90XIK4Zuaj4yGvShGQ0rwzG
	YdGz5e/A0i/1zeXDCHQUcfnvQ1rjMGk3RiPlO5/t6sRxqBb9z1oK/J1FGlc/uKkNKwQJ4x+xI0q
	vFyWvQ3revY6V2AAWS2+TyT6T8+pTBV7430QEd+VZLHHVythd9sTKljyIdQiBUU0+P3tXodQGZF
	d6ANzaehYP0hOAbrSINR/oZS1JaawOKAe9XInVQzEkF/KZBW7HVHJxdBqVt0nwAsS+9awshB3TF
	HQtRSUw+4HhmyczgEw6zoXGDVT9eX8C/dUCkCO0y1ga0P5ZEJ5cMyWIuBxZa8oSBNV/WpH6hoTw
	ADQ9Ue9G/JJohINZqOQOtZ3LSDj+KJw5rQTq4vOTClWAPpiulU5vCemTk6Fq5K9/PdEu7swhjTi
	Bzrava/UuBfVeaZf4CcL9EKAexjnwfF3jGSmoAIQgGOeisfO0RXQP71SYzhy8S86IjG7Klag9a8
	uoeH1eFuPgnaBoxugiltGx5mk1HozD7+5YAYgamzRQ2XbcCSLTaqBGq36hWjX7y+sElddPdUTaZ
	8rd1H9Hr7V/3EQU5wwVtXw2Cb78SYmfGsbA=
X-Received: by 2002:a05:6402:13c7:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6cb352938fcmr2875544a12.10.1797589364949;
        Fri, 18 Dec 2026 02:22:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	nhudson@akamai.com,
	mboone@akamai.com,
	ameryhung@gmail.com,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v8 1/3] xfrm: make the head private before the output path writes to it
Date: Fri, 18 Dec 2026 11:22:39 +0100
Message-ID: <20261218102241.3268842-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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

xfrm_output_one() writes into the head of the packet it transforms: the
BEET mode output writes the new IP header over the start of the old one,
the transport mode output moves the IP header towards the head to make
room for ESP, and ESP writes its header behind it. xfrm_output() also
ORs SKB_GSO_ESP into the shared info of a GSO packet for crypto offload.
xfrm_skb_check_space() expands the head only when headroom or tailroom
is short, so a packet that arrives header-cloned is rewritten under its
clone.

An xfrm interface hands the packet it transmits to dst_output(), and a
packet socket on the interface has taken a clone of it in
dev_queue_xmit_nit() just before. A packet forwarded into the interface
keeps the headroom it arrived with, and when it is not CHECKSUM_PARTIAL
nothing unclones it on the way. With a BEET mode SA, a packet socket
without a ring then reads IPv4 and IPv6 headers that start with the
outer destination address and the ESP header.

Let xfrm_skb_check_space() expand a header-cloned head as well. It runs
before every mode output, type output and offload encapsulation, for
every mode, family and transform of a bundle. Expand the head of the GSO
packet of the crypto offload path with xfrm_skb_check_space() before its
gso_type is changed, after the xfrm_output_gso() return, which segments
the packet and frees it; xfrm_output_one() then finds the room made and
does not expand the head a second time.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v8:
- Expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space() instead of skb_header_unclone(), so that a
  header-cloned packet short of room is expanded once, not twice
  (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
v7: https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..fc3825b5500a4 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -34,12 +34,13 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 		- skb_headroom(skb);
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
-	if (nhead <= 0) {
-		if (ntail <= 0)
-			return 0;
+	if (nhead < 0)
 		nhead = 0;
-	} else if (ntail < 0)
+	if (ntail < 0)
 		ntail = 0;
+	/* The mode and type outputs write into the head: make it our own. */
+	if (!nhead && !ntail && !skb_header_cloned(skb))
+		return 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
 }
@@ -814,6 +815,14 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/*
+			 * The GSO type is in the shared info. Make the room
+			 * of the first transform as well, so that
+			 * xfrm_output_one() need not expand the head again.
+			 */
+			err = xfrm_skb_check_space(skb);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
-- 
2.53.0

