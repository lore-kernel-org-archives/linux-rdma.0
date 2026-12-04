Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796428643;
	b=4JGvVqCRae6ic7wAQYmhKM+HDfZ7SZ8wxgJ7Z5lu1fJiuNyqr2wSShYBV4Lmm7kFXvyO
	 3qgUWJh+V0ST2Na7Bkr2SWEUL79QcswhoiUuF3mO+coAgYqRE3LLFJRDLHzLR6lummfKW
	 Qp2ydoN7Zxs8gnrTuhC5ky1nfcvOoaDbwsFub2GT1e9ZsVvoChGJgZu2Jk7pbvVFSTfPe
	 1JICGOfO83SREtgRC+sVrEXwoQgBez+DEznmiAAnkv9pCcXye9Yv1sRnf+He7bmK/Izu1
	 8CuFCE4sjtUGX1rFL9rELSGIK4JcGGQ/9/xj7vBVFfZiZ23kf7qVLuGmSzo01IRD3Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
	b=qEYij9dDk8jkKDQ0MYO4xxMxqZ3Q2FEBcTMW/hLd+oqa9uJ+7cYyEew8+0VwMxpz+o3M
	 rpRRNgfizI5BDHW26MU7H3VwRM84u8L+ZKcLL0/XFVqXsKiXwLoPWrBAa1OlKGQRuEMkl
	 oIUj+6284lYzIpOYFdD2ibIRaak1Wn6sq1hHlLLqfDtE8iSPaFuZ6IUv6oAGXV5lMhMft
	 q00VciIs36KNgand8AbNOFUoEmnZC37TFb2dp2dEH3q/oZfpPv8SwfzWDR+iAkRTncSrp
	 U1BMMNGca4QmHu0OOcb6cZVDTwpw4eqDcpvhVlvSqXqHmdctaQhkozG7+srJAxtDkeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="O9P6Us/A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4943E606A332
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 23:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4943E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=O9P6Us/A
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NB8Ml1146048
	for <linux-rdma@vger.kernel.org>; Fri, 4 Dec 2026 15:57:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=gALkrtJFxzG
	Qb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=; b=O9P6Us/ANz997HIi7KY4fGT9sAK
	sZnwYBU7bA/+84fnQ1UkHgg96Nc24p+ojFhnQi+7WGYS1fqhXefDDvy6jOmQ35QO
	UkuciEaiQRvbm8B4QoNMDyMEUun7DsqfQJox+DxWpwzmuCs8H2A+Xzecp6y2vLKZ
	oNIXsrg/MbgcDgrA+tA0iiXru+5Of/mHX6fn9Z9tAaFloXTN5l8eNTJ0/ZIIEJjz
	qbCJY+ouRRezJyUU6ttdIR+35TFH1r7f3z5ZSp0SH0JXwc6fCxwuWkkovqFBiMvk
	45bxEXEexrGNA8maoYRLmFKqUDDPucfWWF1vArOnMLXeYf+2CEIupXY8/fg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tq9u15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 15:57:22 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso13913535ad.2
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 15:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796428641; cv=none;
        d=google.com; s=arc-20260327;
        b=V3CEfRCP+ceM6ci0M1nUiKM6C134c4Q1yaWC9UTzZSWcBNVSa5LMP6qqV2Ulm9legj
         FP1KM3fMEnqYy48jjnQ/+v2dUjzU0MSH0NToGfVBPAk/o7rpFFfSQkqfD/MqaK6N5RpJ
         S3AVBW9dEX6KVNnVibE4qj50j+CC3XVNFzVqCIelNrODz9DPMIJY4EtE8Kb8tgxZPjxN
         0NMlYK8aC+bpo2GnvYj51Zwbs7148hFDfYQ5tO+BilHVastxFfig3IAXh2HzLHynI72X
         nbjNX45wiRLe30Jmf8hjnX0Jmf+7Yn6hLrH7EDMxJ+AboTR8rhaLYQyyGLKwOCw1HLMA
         a4mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        fh=/9tM+bXnU1YMON+x5//PDAX77trARG96AzXERUF4uQM=;
        b=RUIYmldqKerENvFO8hSUvHgYfaYYhHeX86nnVtDDtetYIKRMREaRxLR4UECzO0Xm9X
         LLOSx6ybWr3WKLmdinub+4QT5rDqFuwAAINSp8ECcefG9ScCWDX8dQYYs5Tz9YqT7vor
         2yVK2FkBMV6c0aKvP+2McsRKA+LPURtKEqgAdC1I3ByKbaKdli+BY1utkVaDG1YpV6c8
         l8weTpukX1QjcdBHVBTZ817azfDJraWvYWZ9mOzQPdsO8vinJBtmxlgr8+1RwLAWKx8B
         MPt7xTCxDjQ1gaMr3hCBgl0Qq2X1i3+V6FyRCUztKnM2/2Eyuo3a+gRILTjuGmUj+Gad
         E41Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428641; x=1797033441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        b=Pfeb5BtRfVWhx5N6MIjO5ZyTNAeFx+vKOEvjO3teeA8xHOTFq5P8VDlke/25ZRYUWU
         9RK88d1ghvCzIJtosiRr1pi19FdyqWb6DmgCDRdLKoULOwE+wNLz3ddqQYQI1+6ce4LD
         WZYo6cfdl+5Ef9BoC7Ml9v24tOyAvwf7/BAHrnMZOtGKpY0sIriKf+rCHlZYMwejjCEV
         HDqFDQttJUZel770hAQQPK/adGqEH3VcbjiZ5O02JyMUIXMLMbjB1eCiSmYWHWnAc6i9
         2SabEc1+71PWegyqlhbj16guC+e16gR9vUKSj+3mHvhuIZ/IWWWyVtf0b3RTq7AswQQm
         aJWg==
X-Forwarded-Encrypted: i=1; AL+hErFuGoU63U5SahLH3+P37WNBR+WTZL/fLX6EBlDVnmFGagm3gEaHGGJK3Vt2GwoES1DjuRFpU+3VWAiY@vger.kernel.org
X-Gm-Message-State: AB4q+uG4sqX9iDO8PxKgF0Wkp1pnPLvI0a43Rd4Z+3y8/ryPls4/Z/h9
	OUTwNkTpA0mX7NxhmXTXZo2uwZY1ofYZW1YarYnWpiBznc9P9iDPCfwif/JeFA2SUXZhKBdQrbw
	8CPF9hUNBqJAh34rGboPjt0KqsPt9nwT2n6817oMKeD6z8xhXiadRIb2fhgNIQCTIEXx92ljgot
	Md0E7+HpOo8YtuEw7s0PR5oKYI1RcnKZ1IZXJH
X-Gm-Gg: AZFdTZebAOKq1uxm/1JUc1daA9WXUZLQ6rUt4DXd/js34Pb9HNQMyXb1At3GLzVY6cA
	wsrFZ9ZT/zoAx40fpaP2odTOSsC8qvnXWZj2qmlSjKHBhR/h6FdcNeRB8SKrYBbB2o5EjITlLvw
	oSZVeup80E5fzdAEaudeX26Q9Fb4ci/iM26XSOSfLEVMU636g90CQ60FRRz0zmn7/CfBvC1iiqU
	qkbODb6sZC6ApiOPZa9FXbZIpXSfxlId3mSr8sHGyEqKKhF9E0=
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id d9443c01a7336-2f1ba15d5f2mr32966435ad.29.1796428641182;
        Fri, 04 Dec 2026 15:57:21 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id
 d9443c01a7336-2f1ba15d5f2mr32966205ad.29.1796428640708; Fri, 04 Dec 2026
 15:57:20 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:57:09 -0800
X-Gm-Features: Aa3M54qiVYTZikpMJoJKvkNPBb3H0gcT6x2kmBeK4tmqizstnLtmIQTABq1gxtU
Message-ID: <CADh2yMwV1JVRH9iHsVf5_QZeU48BP9D5H4PbHfArm9vwDHcOWw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfXydR8qlxdFjnb
 cfVrISwH8AUucp8IeLKWydSdmpKgRQSa0n2E7FEbwyS/lclcgG7dojkQ/gmbqJANDZnC+s27KYI
 dAeoVLV4AiVuzKF22q6io93LlP/krZOOENmkkmSm5VJGFhpkjQTVFrdGB3uZi+Gh3wFcKoq69a0
 cyMwqi3vvIDTHEd+ZnauN2w4vndOmtJOX6bq8a4VodG7AzxYvLI7l0Vrc4gRcEP27mvTdUcJ+Vd
 efPHhSjl9J4AwZvLRoGSlijenISIQLyzanByOn/RV0b50XkMrl0HwWkbFl7dO0meBW0Yi7p2oUP
 MY/kaWgoWWm8BRHba3L9xxjvRI5JKjQaJ1AaBYsoUslBkeVlRQTxWx/XTEYmlPyq7GHSZ6Z8T3j
 mgYRXUTiAo12pwd2Q15EsIpguzTrg8hp+r5d341Akcds3KFLLYRRGkkviLdFB8ubIsX5+3QVB+H
 X/MZG7mXnC+i/y6xsTg==
X-Proofpoint-GUID: DXLCdKAZQBwmHCZ1rFBCrkXEGXSHOVoX
X-Authority-Analysis: v=2.4 cv=aYL0Dhot c=1 sm=1 tr=0 ts=6b135362 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=ikUNC29xATLVvbRHIlsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: DXLCdKAZQBwmHCZ1rFBCrkXEGXSHOVoX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfXyPH/rFe5UI3h
 hhxAyqLx48b+B/F+Bot46Oi/7q4URM1J5iiPh2UPPXmTcuF8QCEsRwOzIeBK/eb4JABrB+4ASZa
 KJqx/Wg2vOqPcwqNxidRy4LtCiRyM2k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> [Severity: Medium]
> Can the METADATA_PSP dst and skb->decrypted come apart after
> tcf_psp_act() has paired them here?
>
> The backstop in this comment only works if both stay together, but the
> fragmentation paths copy only one of them.
>
> Suppose act_ct defragmented the packet earlier, so
> tc_skb_cb(skb)->mru is set. A later mirred redirect then goes through
> tcf_dev_queue_xmit() -> sch_frag_xmit_hook() -> sch_fragment().
> ip_do_fragment() and ip6_fragment() build the fragments with
> ip_copy_metadata() / ip6_copy_metadata(). Those copy the dst and the
> skb extensions, but not skb->decrypted.
>
> This action can also reach the same state a second way.
> ip_copy_metadata() copies SKB_EXT_PSP without decrypted too, so a
> fragmented Rx PSP packet can arrive with SKB_EXT_PSP and
> decrypted == 0:

Neither path can be reached once the PSP fixes in net are applied.
"net: don't fragment decrypted skbs" makes ip_do_fragment() and
ip6_fragment() fail with -EMSGSIZE for an skb with skb->decrypted set,
before any fragment is built:

See

https://lore.kernel.org/netdev/20261124010601.3995693-4-toddfreed@meta.com

-Todd
