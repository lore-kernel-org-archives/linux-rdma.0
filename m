Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256207;
	b=MRi5QK54hl0uuoFPtXr2Wg/pRcwJ5HkAgZ5aKn6ckl4yodxcTfnCNpdNFd9TGbwwvgtf
	 OarcYhTtk/0dv0+L0ZpytLbBo0UcB0xv6FQejOhdr9kdZXOMDx6BvNJ7wup4iMXI+/TxZ
	 vDMrxfruDlb++uIf7qCZF3SiiXr8XNeCO4e24UsnrJPiIMJmqT0mBW4qTJAToPm1qWsa6
	 pcwATNs3CUWfUqXiT+E90ZEgu3S71ChZ0Apdn0YkoZY5v+ytyI/o0POniQTFIUdyyKxPw
	 jHgU8UYlbAgpcWmzsalp77KKsvZ3+GzmFhxEf6r98BLwnZ1dJKZrozs8LqYYxgfwKgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
	b=1KlCV4JxNJ7RyknAyE3VVj9NRmGuU1lmbacjT+dsCZQGDP+YwykWxOFnA4Je7wpHroeU
	 saDuYF2I0zfFCnpMvil7BSWF45PVf2Pfi6wzO2sRBELCJYtT40xm8OsdfFz08YnM2OWHh
	 mUqR4RR0UNf+/wWVU723edpkF9YM3qz0jwYmhjEGJGbcSiA8YCgPqBODAwJhU6W1NodYk
	 BnbHmk4RoEvrWrMFjtQjisCmHPOwVTzJlHOyCNxqszKKAOqwbQgeRKuEzIXP7bu/+JtOr
	 HK5+VZrSKxAciiPilDiJIwUUoJs0NlmlAn+cDpZHXiuqG/e6WCOlvAEV2vYcnWanMRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Z2/tyy4X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CFE606A33C
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 00:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1CFE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z2/tyy4X
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFnMe3241980
	for <linux-rdma@vger.kernel.org>; Wed, 2 Dec 2026 16:03:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=68+SmsYhUJR
	SSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=; b=Z2/tyy4Xx7AN+LMdKtL7YJ1bI2v
	iv0yj1RmsJqSb8Q9+tkk5iiPFWa34KimU3R50Ik5lvi7hE7qQZbSzKVLPt+5Vtgv
	JH2QA0o1fFV44x8NANI9LEb0y/AhIe4J82bB0sAdTA4nUX9UofTUDBrJ/32XkoUW
	y4A6KJay3le6bwoF/DXP1rKqjNj+E/LrzWY6oqTRpZwBCR7U873d9wBkYMNUjUHM
	ImcnLgjJkn0g0PvV61Bh/svz9Rr6fy8L5tJOGu9Rb0sniRNhtX3zc709sQ1wbBAE
	qU0vapSp65TJlHo1RcEvszTC/CoVv1zNh/Axx4WLKfSm7tmnu2OqQy2Ztdg==
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja3803rh6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 16:03:24 -0800 (PST)
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e011829easo8145455f8f.3
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 16:03:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796256203; cv=none;
        d=google.com; s=arc-20260327;
        b=mXyrYhpGBa7KTaGtf/sdVxUcr4HC15QIjRQgNRT2ZQAmRHV7Dpw/65kFTnmX9pc89E
         ZQHRofIOYNq6SFFw3snc1t090gMGFcHoNCbW1Rx/fRQf/iKQZHQLtLfnHIjg0Z1a03m6
         v6oUnfrQJQEfBiAYnQIJO8Bi8NtjaHD1Rg9BWylqyiMMz63d7a2QmdyXy9cQfynXReSb
         GhPy4ZboVuuPLnoGkrAb9qHvsr92diIPLobKhJL/w0NMPTM8OK3dFadrN89XBulE0g89
         xBETLLlP04HjoTzCNc6MS6msZ1BaiwkpEB8MOAQRLyUgNvLDnxb9UC2P27Aa3xUMcnHI
         45jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        fh=5RlXgfX6tTs/3aUAcxErLOnXsUlRqMH+ggnRGO82L/g=;
        b=E3fKcLobMgCKSV15nkCLlj2WTMp1rEltx4cr3kcrUAiTuwmpF/bx4tInxoQHxRWK9o
         TKVU7bDxyd1uSLiEXspiLP8hy3AukCwQReg75b7gs801a5j/eBUfVlMeIF72KvpigoRZ
         h4YGUTuFfGPOeCTN3/nO0XZSEv7DySkmtrFc0S5BxwkbDlCvpaeNMRTZ8cBWGIOua4Gu
         KNz4RoIFpxuaI5u6Jo/3daNCRvCI3TbNiUAj+QA4BITVdgLmr946i7ZHWBFSLyLyyAGg
         e6AatA5ndS/LUGKkzA8G1+KNUZ2q1qeG0OCiBVa4PCmDPHk9aAZvfXI0X8pxmzceYIBr
         Ubxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256203; x=1796861003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        b=OblgdQjBktkjkx0CpQhrqH9cQC7hJIspJnQsW4L7uS2BNKlCZy3cDgo09A/IgVFG9a
         9FdgrdKqlSS6vNmMPOh7PyUo8uwfAYoIBocGOsmXgmAydQfwJlaeA7ROWTXQ8cnjo32D
         nh3eg+ReXAfbrQR11WNrtu3B1tmR+lUUEZWoIeg1Jm/5VxZ0+fF7I3k8JOzTbdb7ksl/
         akO1gdraUFMpgWjpnuy8hnNIFdKX1VaPb0QlqUgxuZjxE+EyAokcAnezli4ypHs/12bc
         dzwmZMruBBOGedco0xDvIwA4jgYuzSu9jwceW92z1YhkuI6tELs0SNvL8l9kx6lTiE17
         wXfw==
X-Forwarded-Encrypted: i=1; AL+hErFI8Mvdtb/GrXpFt3+gK1makaI4N4FlcyPhTfCC6s2GANpo4t2FosAW7PCdMfk2zVFpE/BvTEsh/Yoi@vger.kernel.org
X-Gm-Message-State: APuU4Z8W0yFn6HEVEDEJ0AgMy+tGbGm7d1jDskyPhRLEmVSa0t9vY4hi
	GymFTlhL1KyOk2Q1WdblOZA0RlsQ/miitLUxwJpOkHg1zWD/gs7ZjwqhI+euUL5Evp1tEnkx/Tk
	DGTbJPhNMHD/7Uoku+v49hyKs47kTjd46vJA0Y8XpZpPgooOk+YwD426eVTMd1gEtKUWt25Ldx3
	hwC2B4vdbdhljNXOm5Fmw75th/JfBw3yVTZtXf
X-Gm-Gg: AZFdTZdcqFxQWyLQ4PNiz7m0rMutr3t45FtdvbXJaG6l12A8KxUqZS22AQJf+KmK+xx
	t7/dLCllNSfH523jeuxQKzW+WWQynyukUvFvO2ZcVpb28Grc934pUBA96QGFtPLzh1rGKliTtii
	UpXX1XPpqIu3BYH6cVgI0/xFCItjHx8z382Bx+Ll7KYGcivTY6uIhUq9p/uhZxLKjafnjgeFk0v
	H9kLGJRBYn6tZIZBVPaqakdGf0WX61w
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr809743455e9.25.1796256203601;
        Wed, 02 Dec 2026 16:03:23 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr809743375e9.25.1796256203305; Wed, 02 Dec 2026
 16:03:23 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 16:03:10 -0800
X-Gm-Features: Aa3M54oYj7iVFfiuuHNSBlwNLmHRh-NNBUhtXWiafhykcccHIn_N_5X8s-wl1m4
Message-ID: <CADh2yMw2CgaPzcFcM4in5HHD0FPKWBP=gjPjGg4bu5AKrTUZow@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-ORIG-GUID: S_l5vCZtwXCAI5XOxrBuQbPFnJ083ZRv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX7Hd8Cklj6+v4
 R9xu2gTOWxm6fvpiQqcS4fcZDY54ImwdaM/mQdqnsw51BcbqVnosZHwsQ00QU6HJsxMxd94+lYb
 ZxEmzzZlIXqfTAj9uj3HdUyZnW/LVSXXh49DUP2L7i9mqTOdWQctQ3ob96hiZlkwNewxXx1/r6O
 50fGh2mISiL7dCKzW1GuF04NOl+xWPfwFIt7CV64An4wt2/YXwSpO79nyccvqtd93fZuq1JUFCW
 SI50RoQSdNxTKn6wI/giwf3kLQ5YlBVyqYyUeBVAz/FmjN9+iBcKMBq9oFCBgSy3tduLfAa3UL7
 NozS9bf3eF0EJ875sw0+n35/ik3kfRlp7/GEHPnf4Z33JN7eO5ehTNLeFXzHWgMOUAggATVC0Rx
 jog0eXDTQdboK+y0E4SZBBQVPzMoQEOP8eCi3id/jPt3VNUsdbT8EsopGdXSGLYLW9V1uwja37V
 oglfaPMaiuvLaez4h5Q==
X-Proofpoint-GUID: S_l5vCZtwXCAI5XOxrBuQbPFnJ083ZRv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX3XW5lm8mOI9q
 WoAur/lYyfzTpk8RqBiufSqeg/OwogaPVEuxYvvm1a4oWgx8AXGn2WlqDyTBJxGh6tTbJcLRs4p
 nzmb0NonD4uGuqp5eN9FSrXej0nKM9I=
X-Authority-Analysis: v=2.4 cv=ELWTQFZC c=1 sm=1 tr=0 ts=6b10b1cc cx=c_pps
 a=I6ewnrIBtnKHmb6SxpX7Vg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=XEh3hdKRZFx7iLl6bzsA:9 a=QEXdDO2ut3YA:10 a=MqNruPmfsT8GavliLQMe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

> Wdyt about adding a helper that does source port selection here?
> Then pass that sport to the psp_write_headers (unused argument btw). The
> block in the header writer is then just uh->source = sport.

Yeah, this is a good call. I will also clean up the unused sport argument to
psp_dev_encapsulate(). Coming in v4.

(still looking into the perf questions)

-Todd
