Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092710;
	b=w8twVhZ//WuXmhlM1vjD1a0PgDVU4z/IdRYuECf5pwbpPaa6K5UDOEIdtodXHi+2st5i
	 n7Sn8y7aO6M0CvZZXUQgZKMJadHpGwsyM9fYvweVOz+oF+eAwCNn3rRjl7DXUilt8CZdN
	 XFbOffCoyqxKOeMrnlsaNGu+4NBK9PXZdOxhA9NO25nZmkaDdqy+HIROXQCdbyzIcpqWD
	 eC4uAWrZxsSLNiCsVyJ7GybWNL3hhBLTSvQHg3NPuXtg3ApoVP4l6Q7DZSbWe1LT/nc64
	 nLUrx5TU7VWKbBU16skXBX6xsNkUCN1rKMl0exKloUmnmgXQwfR2ony8UzYHKhjTXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
	b=bL6Ok14JMI7mZmZni+4pOs5FpXE/oNo357Aub2+mRNXA5lrkP5F/PAN65LtB9XIyadP6
	 r+0LGHVe3SNqEtspFlWesZMNI5K+N/J6IQiz64Xc4LZjtV/4RbLCLAfVIxSzQeBREZtIu
	 E1e71FO/LiweAbXMuc/+yjSvqa8VNk/z2foUnptt8sU+6EErU0qqlLyCY3aNGgvTzKgKW
	 x9wIoeCOCtwUScfGJ36TVEp263DKrhAtWUhpUtQG4J/iOKkmQmqf3IzHM07hDBZVoobmL
	 4xyukRVe+IYPDEhUXbnuPkqb1Z5FmwHtKLWzFfcrKWDQkYh2KSFjAXt2CddyT+PoPDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nB7Ml2PZ;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452B4606A693
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 16:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 452B4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nB7Ml2PZ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso2125039a12.3
        for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 08:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092708; x=1797697508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
        b=nB7Ml2PZT/rh3K96oEwu2tKYircsY4HCQHWpyvz6pordna/O/R63tCti16Ld6HZkj0
         J64hTT2A8+nRlkiC0OdaaV1eWRRMIFLEE7afUPoCES+Uc1WB6rF4PETjtaaqudWx2oWg
         WoC9VlM1WD+yZzIvtsAOjE1oWuDBHRGZxIcQb4tbHJQkno7NK6UY3Dr/BA21W/yNHSkK
         KE73Pk4NgHdOlRFjoLW5flLjpQVhi+8PcSiwTYk869M2UQLhtIfhtsKB82KD3aEB4Ga3
         wljh7CwrdnF6euNQSOU5hKMvCyL7i9AU4PTjf54gsdTGLCz6Y2osnXPU3KDWdl6AzLPh
         nd3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092708; x=1797697508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
        b=sJKJjq2kms9jHSZOs0uJjv8Sv2lMuJ77Nup+UPbTaB35ejKZhf4axIeDTSMIUPCwaq
         ePizp2CClFYgDYJFBX7JrpoAECVsFnTthOaLt3NzC9fauWaUEPTl2tE1fzzgAriPbnKP
         Lc47YbqXiageZVACPLd8VuTWJjIFSXfWVnnuQ5Ie5ZzUynyC8KCyFOQu+FlS6WoI1Olr
         +sj3SQjjC7KTMJTpyyDK+AIS64lp7cIcWuxVMSzPFC6pR9uVEA0wG4A6LoVQe6jlZ+nu
         D3eADzC1q9sUoDVzYpRYJgo4cGFmC8xWYYySHhFuXRW2cfLBIgX+ImzZjuvU1VZ8m1UK
         lxDA==
X-Forwarded-Encrypted: i=1; AL+hErE5jx/uCgmjqhC1WDFn/2qM96rQKpuA+EDTLLLruA9cHDs7SHYSzefJAJWEEMdmoQAoV69VCjMqX6Ua@vger.kernel.org
X-Gm-Message-State: AB4q+uFBEvMNBEX9KUnPYqaNUSZ3v5AnABdncHFqvfVw+goehg+0x9WD
	CnQIlKR2JGAh/PHV3QNC2uGbVmU46+nlbPvr9zh6iL63V0OJ+ZaOrQCA1ZAylXPUzQ==
X-Gm-Gg: AZFdTZf1HgF+ZgMhxhRqTzgXSEJINWjYHeO+2Zq8dn2LGvaLeTl23C76tKveMH7NEMp
	94RDV1HZHFsMC3OcchWtnZwcz49bGq2Xjti6w8JvvEt7nlsL01WLBDLYj5cz9bUeeYUU9dnaAGU
	D7stmWczF0pT4U22AKbHTgMfiTGn73Zeo5zKxm6eiyEZdVkh8cJzF29H6yA1KFgesQeJnjXS9TH
	RgM2bJHIthGN2C9hvu2ZpnIO+B98vvbWOZtLGgHcWzT2apvxXiokKFho6D+bPeDCMPFSQCc2rKB
	pTKvUBSoCAMC9nN6hGgu8AaXhwvkHjk2Skq33i9qBY3Gt5fxqBMcWY7faxM/vNqM7IFpfzfWXpG
	RaLn1KuU2jfW7Bd01+pr2fkicQUUGOIa/qLCmpydLcJefvoh7x3D9zpo86D2YlAyWnue+/uvxnL
	/qObs1ovrgHU/FOdxpO3lrNbrQn48GLV/yHnZUbWGC4V91R25A+Pmlh1G7oXiI0hP3ZrtLib4D9
	2IhOIDJSNNocGBK0nnqSIaYObNrt/4StZs0kOZoXbsiVH1nrOBKxa/M4hsXCp+S8qSYv3s8RozD
	EO7wrfkM1GNjGZIdx4boKS1Ot4IT8b/seQ/c+OXeTPcQneLBPT02zmao25+pKHFxDIMXv1WtOFf
	cOrU1dGrT7becAY0AfFgFKe92Tmnp41XNltSaxH/0ubYC8GzYg9ceC/Zf2So3tMNxnFRBFebfU4
	xl3xVuTJIiA9cKnF3aMBrGb7vjHr/c/8VOqznETcMf+SpOPZ6tnnCCnSVj8fJdfc/uPlsdD9LiH
	RtLe/oskrrBQdqckGe55l2LHTG3eJH64soCpn/XQXskXNCao974yMTIu8b6xPERLyxzZZ+UZbWa
	cdVIzzEwTH8=
X-Received: by 2002:a05:6402:2792:b0:6bb:1309:f0b6 with SMTP id 4fb4d7f45d1cf-6c3c214d56cmr899889a12.1.1797092707514;
        Sat, 12 Dec 2026 08:25:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d883esm233190a12.37.2026.12.12.08.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:25:06 -0800 (PST)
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
Subject: [PATCH net-next v7 1/3] xfrm: make the head private before the output path writes to it
Date: Sat, 12 Dec 2026 17:24:59 +0100
Message-ID: <20261212162501.3576906-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212162501.3576906-1-julius@bairaktaris.de>
References: <20261212162501.3576906-1-julius@bairaktaris.de>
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
every mode, family and transform of a bundle. Unclone the GSO packet of
the crypto offload path before its gso_type is changed, after the
xfrm_output_gso() return, which segments the packet and frees it.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..318a4873bbe65 100644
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
@@ -814,6 +815,10 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/* The GSO type is in the shared info */
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.53.0

