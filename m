Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128566;
	b=z1APpsHLzJvSUjDLWuQJvWMmkv6s0Q4Un/G0ouWecRN3fA2pRgVQ4Yfy077WdewTMl+y
	 v2TvX0YHlhVotLTPTSlnRDzTYMtSl4IgalNGCulGhPCVT0HI98OFn2nSMtkrnChzn5fgW
	 NIL1GOXfihTBbbSSSbvitLEPnfxeTHhVQywNk+3vVdC6Wu3bQBHFa3A2VhLoXxp7LFke+
	 YyFgzm1IeD5Uzfa2JyOKTx9AHWx2S5W1y2xh/OJUWwiiSrLYjQj2YrFsxl9IBbYxTibgw
	 lGttO7zQDdN8cAkehqXNdkrWDYgxRArlINBszcW+QOS5lOB3jSyjtuj9ruyj9O94tAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
	b=r2rdvWTdW+ewoiIeEv979O9FIS+qKjXnhQ6VvFItWiMw73KxDfVmilmFxElDncKjpXCP
	 DCsrmrfytzwjIeTsvVc09G+afx9vusqhWP/29lGAUg+f6xnc3WOwymESbFlYzLHSFOiTz
	 h5rmPlYD51aKjrlBa6PAMiHm3iWi/qMAHQ3t2U/yBxpCxrzjL3vA8EhrjNY/tICeSt2hG
	 NHwBRYt+BvqI37lauStLP/+TATCSYa5EaNAfR2hYuA7vFZXNQWqbAYFicE4VJ3JEr9k1Z
	 C5VzT/GikloicX6mHYZq2SJ4Y9dJ2H0FFgLvjDWNVOgmeAQA7YlytSTcNL6KH8rpMWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CD8606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 16:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3738589eec.1
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 08:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128565; x=1798733365; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=rKZqqu4KKU+ZjBI+PXWJ0Q67Soo0gGR648Sb2MWOBMYx1qChesv7elSyLaJY8roiNi
         4dlvvRWIKSESa8JvEwl+51zNCQFeIsQjGojz3y1O6xW4AlDj8jvEM/xVlt/U8mrlGLMB
         xA2GBzKyCb2Lr35lUJoVINODpF2GzmrCxR91lYN4h8JzxLNqTxqit7ZqsK9Mtr/LVRaP
         qGlQ3j7nDRlUBHB1izhGknOzGZmlo4NJ4wAag7EsAYwpQs54HwCxBFXfRzoJltUveGgM
         Jfmu08rz6eKKm8+LXt8iuAUHa/q5iRFULgob4QZqWi69Kf3fvC7Jus5GbCBCqHFV/1EM
         Do5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128565; x=1798733365;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=MEyanEqp4GkALHId4BWZEd21byBs7CLBXhPo5oc867FCQ9SLXum8faRYpMW87felI1
         Xq5pSnP5GXyoULjuPrX/qUIawgFW3nIUkAmvYeqVNCpZlfpglZPwfShCinHvAr8oLYpU
         qruYaP87wfvC06ZcAsHTAgD3OuZYSo2i47aUDVW69kbC6+wXB4qAEogqm0EJQu6Ff09q
         8mfvaEHGEkNd6mFG1ysZqUwqXlol4kVseyk8V73feI+M0UqIuPCxEG1kbHP2Eo7VSWVl
         gMa2FvBk0tvrQc65fvtAW3JG9zy93uiTNa6tc1wEpoDKyzO5kxHQ928zz1wEPHLhlSgv
         2Oiw==
X-Forwarded-Encrypted: i=1; AL+hErFANDbftzZASHWLaGufW1YnPZQurmI9WpSDoUqJ6D9TfMj6cqUmc/XiT5INrSvPRa1X5D65URV07b3n@vger.kernel.org
X-Gm-Message-State: AB4q+uFYSiIkFiQ5IvMWZ7KaBtRSxnCXfdNUZX1QRGy5Wdd4LZJAgd6/
	ZprtXY5h5mgwW7UDWc/bC5gET/2uJkb9ErDKnlo91MPo34bK3ZtO6sBG
X-Gm-Gg: AZFdTZdUGeVgRXnurB9x2UAa1ZEdRW40+kJ3mEtk5YdNE8c2AoY7gTpWK14XvBtm2mR
	bHxrskBnGzjAYYvAqhgndvCuzS+IMDkZNfyKXugrTFJr584A1O9LOWueS0GyhFHZtq3vhycselS
	+HdSc1bV9fBrSzVCzPjUZS6URSWpoMF9uGXBYM0xaEMlqu+/+/LjrPWib8hTj4pegGQidwyKJp0
	3irp/USoeVSZvBnEpXTsMGDNNtdgZuwlusjaC+h68GvE/t9YFJ56JfMKbZulGHkqAwQZ5CPPQ+C
	oOX4Q5c0zxC+XInX+NTE/h4AwI5/ki8IyVj4OVkDxBkXIr/wLLyapv3aFXPbdb2rIe5eOIJEr5a
	/954DIftLRHfVKUsVvXJeo/Bds45nR3OSxfO8Fi+P48IBUU1tRsEdPDGhozKnpeosulQrz9d9EK
	WPDQb5wM4kNT+Kop2GbXnzbATkdNPl9fdHtw//WLnbbsCdJZI/DKL+djMvQ1/1+26FMbUOgL3ja
	xRdYmTZEF0BgixJPm/nZ70cBbxlRWZzWMw3ii3rmetwqjhgeo7A/YtG1bHlo7x4u1Gk3/mHqNYq
	ow5JzsjyxSebFaQdCBP8fAtltVMRQ9kWNseAaX0m9I1HMAnkZWTmxqOFfu+TknGA7T9PuKc39cn
	faknQjjDS2Wj39rnBLT65RzAmF9y0elXiDFDZNH4xk06ROVLlinVTY+J2ln1o9TyBh9daNlgQ8g
	==
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id 5a478bee46e88-38d05c09ba3mr10324239eec.16.1798128565359;
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm20159110eec.29.2026.12.24.08.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Fri, 25 Dec 2026 00:09:21 +0800
Message-ID: <179812856196.1911.14692375808151689857@gmail.com>
In-Reply-To: <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <179804542085.3287.8006338285816503365@kernel.org>
 <179804598243.14107.13184745656134319779@mail.gmail.com>
 <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andrew,

Fair point -- it is unlikely to be triggered in normal everyday usage.
In our test we injected the failover_validation CDC artificially to
reproduce it deterministically, so outside of a narrow multi-link
failover race or a misbehaving peer it shouldn't happen easily.

Best regards,
Ruofan
