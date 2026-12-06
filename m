Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576268;
	b=L9h0Cn7937zQUdIlJbvUeYurgS5/Z8/+FKXNMN9Sbxe20vJ9uFNrAqWRcZJuZfurVmWq
	 sPBU7pOAuHspFjkCwID+OICpo/d3i9X0AaIa6GYed+zaQBjkSDaB68964YVGx/zMi2vB9
	 upmpSOA/FdNFekZNU99f1xEzWDOh8QmGd6A7b3o8n+tW6mJBK/e0ozQgRQ6emng8Xbfm6
	 6vA7cdeJBww9Acrl4MXjzP+KL6cxY1ixGbod0g8BVSKS/ZvJ6c8wOYnbdkkVeONZJKZhB
	 uaE3oooU4w+kHu5JMIl34x8EFgLLQxCAsHzedtRLi7p0wybv+aPJtFx2LmqQ9+adSCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
	b=1xWiWsqHBkSnjTD29zTFo5UZt6RktR+H3KFsctI3Zogs0J5vr8Za3CzC4oQyH5Jyu+yw
	 0uWlK03SOd/Q1mMfKgTgUNASAz9+blOUe0HKcyKyyt+yH/3gb9QYkPZbwwUuJLG92q+j7
	 SNaoMPKdxXI0b7OB9jushuvIzW4vv9cpTLOSnRArIf8I4HcoQgbbKHvOapmD8ASfc1wH1
	 gbtUUW66Qdr50xXC2O+SVFAJZJV5J9D3Vtz5ioxWPRh3uHCqvZt7dgBUflGfF3hBxIYCY
	 D5p3CMJ9J+bPsmAshahbH0woKCyKkKCkUiNzsr9OpiTL8hT2eiVzxDzGH4Dk7in6M0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11962606A698
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11962606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2571817a12.3
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 08:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576266; x=1797181066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=nprgaNCvait1/NaxKiurzskYiXvXqON2qF2I9UNHUyP524mgtHZKWNeDt04wO9FbDV
         tkDR3dTa87d8zQD2YTiQRezJgTIyq1Er434dkEO9ZvM9LgvwA/2eZMH7urqBpNunBIEj
         gS91aQnjDcSYNyHr8yPEz31ONCebxqfzuTrivjblYW9dojB3zTlHcSRMCSwZvk75w5IX
         sdEmtHB5n2gTMXb5fPtM97n4QU+XkPxlAebowlcpSOeMYu7DEpkLilhhRc/Y5SJLhUef
         rxdu9+psW92AWkNII+kXgHELJqScrdIRz1nVzOz7Ov0o6/yD4xYeiSTvuC2jOYh0Be+9
         D1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576266; x=1797181066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=x0sS2oRran1AJxAh+YCbhTj6EUQFrIO10HCaEoM1ghkhjTRUIfSCsS4ujWF6ucLVDX
         c0I5+FApds6anMuFBCEudCwTaClR5nZsPppnHIHAoxalDZeduxF/229GHhgK43jCCvRC
         SvY0NG1WJh/166E9lru1icRkBzD8UXLW+DWJ9uNWZKnprGtIkchye+sHXQKOF0OveSkg
         cZmf33lskHcoqWfuylBbYrJdnPMeE1wuMUV/ueDB5/gjwpC6hONh+SVUE/4FNwHoVyW4
         nwUovtdEkMQ6dxzHo5R6vJ6+G8X9doC2vcxHko0b0v3wV/S2pnzYF3ouZYb3EhfTPGiy
         utxw==
X-Forwarded-Encrypted: i=1; AL+hErE/UN1PSyCebgssq9DK+wviyhwZowkAJgX6/vq646wOpdPQ/IPJeKiRcTczShSotnQUEukNQbs9C+e5@vger.kernel.org
X-Gm-Message-State: AB4q+uHmWFG5tg1m/Q3mjsFSuCZhHmnCTVzlqvk4wOxMyMb50FWrM1ac
	MtDSmC88kiXrxj3QsZF9yC52wOM5F8IvzgkC2sdANCBTW+rarUFEpcrVtB/lzOaGXQ==
X-Gm-Gg: AZFdTZeGzmNQZxIveAcV2Vqd5UvMP6JWT27sAfjyRxkSgNlDP2ZcvfRww3PwANCs0U/
	aQgqjzYI+Al9tAzhTtwKZCoqaMjLvdrEwp2ZlzYUWGGUnpq2hVtooRwO6B+AOR4NkLqgo08uQU0
	ZfjlNeAKZJPv6fM2ZvDRB0akTTV+vVgNq6C4pZFF+e3ONCYxaZpUuFKAUY1qcf2OJDPNLlf9TRE
	HHKc9FFfF1G4tFd0YFm3g3HYRnxInDyOotqymcGwHNs6ssXjVcft5LehbfZAikA86d7FlWfG/Iq
	pLeqBn2zeo+EIPCMK/aA9ur2yyiZZhVa6g2s16wEkncTxbwBZlkFrm1FAl4fLkY90F+CkYfSdXr
	FQ+pcVxMgP2W0zKv1hvvRsWUZcALyTvRIN8fRGXCJr4zEg9fLVX4yAODfJ6JDvAs6bb52+vNmF2
	R+b07Av4sVWfe3lBXiTIyEA6dMKybYYoEawBEQ4qLKrRwgK5o3zTkT5fWkd4xrMaCGuNnWa1S/l
	GowOm1PCb5YhhWBfrtc0TZsiqyCikddn9YB4YuGlK2S6W9xqgcNNOt4E8QvDp4v/McZgGzyGmdD
	eeec0i4DxaL8FJaeUvgomAkmbFBerwA6TC8GA2gWi0lDo4j9ddZCWkZhvmBfp7dRYltTXzN/7Rc
	xxy4J8a3HHb40BLxXzeqvlifLM5XGzxuKMOUJlcGg44x8YPRNpem+hbHMsUmdwMR5DbDot5mW7S
	Mx3jA1Qub1upxDsN/OD2kcbxot+rJuWAYq9eCF7WuflEd9q/vvCMNz42ubRNzCdkLyJzetca/JV
	ACwR9WvN5aU4M067RZ8ST2C8HmJCwg2nOwBqdY8RsKjhiEuZ/SSX8JyvTsB7EW/I+5lszjrSiap
	sFBmEt9/Z/LiKPaZ3uGjdxU6N3IrN2ZZPt1jNfQQwZ4=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id 4fb4d7f45d1cf-6bcc1837ac9mr5136795a12.23.1796576266447;
        Sun, 06 Dec 2026 08:57:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:45 -0800 (PST)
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
Subject: [PATCH net-next v6 1/3] xfrm: unclone the header before the offload path sets SKB_GSO_ESP
Date: Sun,  6 Dec 2026 17:57:40 +0100
Message-ID: <20261206165742.2696132-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

xfrm_output() ORs SKB_GSO_ESP into skb_shinfo(skb)->gso_type of a GSO
packet it hands to an ESP offload device, without making the shared
info its own first. A packet that reaches it header-cloned shares that
info with the clone: an xfrm interface advertises NETIF_F_GSO_SOFTWARE,
so a GSO packet routed into it is cloned by dev_queue_xmit_nit() for a
packet socket on the interface before xfrmi_xmit() passes it on to
xfrm_output(), and the clone queued on the socket then carries the ESP
flag of a header it does not have.

Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
does before it changes gso_type. The write goes back to commit
d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v6: new (Sashiko on v5 1/2).
 net/xfrm/xfrm_output.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..f4419ff8dda03 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	if (xfrm_dev_offload_ok(skb, x)) {
 		struct sec_path *sp;
 
+		/* SKB_GSO_ESP goes into the shared info */
+		if (skb_is_gso(skb)) {
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
+		}
+
 		sp = secpath_set(skb);
 		if (!sp) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
-- 
2.53.0

