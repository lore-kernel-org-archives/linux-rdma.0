Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751158;
	b=5BFfYl3tKYUhYtgAmHYGJI6aIKNWVQ/mDkz0icGOquE2hfOyfjhJ+WCYXQSHLf16QXLq
	 d38DWXlm1pcBOGYaLKQ5EYouBbeYy1ciPK+AjJYVYpGssh5NnfzQ6eI01eOrFat9O/7EY
	 GPAr5Qflt8zL9ylx/sRcrqU/Ly3iAA08kXoZ02Q+zflDXZQXRcOHED7ye4tx3xmDGNbr6
	 DvHr6UxW5k24x44PXXIyRfynhMGhl4nDCJIKv/WyoWufXsqyHpZuMxwFhL50vhOyqZIy/
	 eBYbzE+bBPVItPel8KFakByKTBw+GDCoWD4MBeM2bRc8Q1MPlUJpir4TX9i1Lc27Krw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
	b=HYDE76dUE8yBM7irstn09evA/O+AxepxxXVAva2LHmhJwXiw6Q/UGXbfAQ0j2r9VYSOk
	 wIuE+LmwIKj+K2v9GrWneA7jAvjmj/ig/fqHaTCZxPuz444cenk/7m/TeXFDj8MZT2h8f
	 MaA3z88NolrnI4xIrVAJ/8IkdYK2GVR2LYwySMeLA2XNbke28hlXm+gPeWnQ6ZFb5Uex1
	 qDelMGu9A8jjtj9zBQ1mn3AVI4R+MwF3OgzEhRaYlz/aBsPY7VEolrcQyDxB7c6CGsj9Z
	 HCqKjBh/XcTUvPR8188QGvnj8GBxX3DEK/GINb7MO3P+GxlcCV9+3sNPffbUwlJ6lbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA68606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 17:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HKlT9126912
	for <linux-rdma@vger.kernel.org>; Tue, 8 Dec 2026 09:32:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=oZNXMGptXFV
	Jmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=; b=CzEu6t6kaXQacQz6hRE1kqT0mtG
	e+r588ph92eX23FS3DGwwDOtPzZgYMy9Br2dEHQ4Ss32U5Ra8OfwsfcN7JMNfR5W
	LLJ/685VJv0Lfj2i1tba78mfWMMtaFYmvt1Cfs03lasWsKYPFbnGFUC51wBdDIJi
	ZaBHFdIXaxyFPOX6dI9W5hpdnLipI6SANqFnJBdPSEiCocoRbCo505aSW59KCGU1
	GRXtZ/1ybpLveDt+f4Q590rAsuPMGUwKxMaKsM6+Aq8OunH1dKUl4RXO8E1/vHvZ
	ooSKfUor04idnHFqCfxnQV3cH+OkVM7rNJLsIJQlyr3rwTkLu3lFiQZ9pwA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jejar9x6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0717e54b0so927925ad.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751153; cv=none;
        d=google.com; s=arc-20260327;
        b=PyOXhaaxDskjwZONXBBZT98PmkNai9axgqlzRjQI/Q/0Fs8x66Pkviiri9eeSQTHQd
         NdzHxCvgNImMNLZUD4L/jDnbNWgoSycdx6efpGuMgA/MtrHYPOHOb0cf6PjrxrftddV/
         90u67ZENbnVcGypI8gxdWAhuAwneDH60ilyG0NRNb16qaLFEYFZpYhczw/aKclhv/Yru
         fNl8Ybzhu2dEhAPbytrdQze6z7Ryw0swVs7a6NhoGAY6dG+3EX0aALw1NJVrxtzBzBaI
         uB71sWxDnH0MAQz7jrJL/gVIT/XN9KU9sez/WkneI3kDCa5Yg66RYvNfMORaVS1awNVB
         EIgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        fh=1H6wqjz6MfoeqmIPNA5K6ELixlJTk+TPr9E7xwAmn4I=;
        b=gQ8iklysvAOZ3MSsF8pJ+g+et3Ag0FV3ecm57a6HFomU81Ig36nx3+EB/J0L/HQuLu
         RZsA5hVFLhHo+jh16G7DNFrd51DTaORJfI30m/iwbzOkCqnzHRfhyZwA2IdAFSFRWO52
         S6dxxUGCW1dJyYwqDLbdkfzoQTqcWSrmaQ7VD9ocklOrTWJc+gjQcdF0UiVXXHrnwrdz
         aUbNvx8fZ+WX9G8uf3nK4Yt2Z9qlbQ1tQgg9utMFjxWgpua8D6YqgVgO+wuVtgssBX4X
         FGwXvjogGF5Q50TJUjXkq+uJfJk3o7BzGrGG+VW9CabVW3FpjAnyRyXlzfFlMTOpXZ2b
         vGag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751153; x=1797355953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        b=z//kodkuxA7dPj7mlxz4sSnXaScndPC6N7bAO94DBZx6JulpyGSdVdsvowZ6AW3lDt
         HfIrepvhyNUFOsWYqnPuR03m632w1Swl2Tl6aXi8oBkC3xy8Aw79rhVtTb1kgdmCqOYp
         hOoPqCk5ztLzD0hufYZhS1jAHMFFKQjdF/Mhw4Z4NGBlYbO1E2Qkc8PBERkvLnqGvMUg
         FPhOyMfDMjRP7A/ogEWytPVKZmSVFCBiBmemDGqKsawhddUOJ2crQVvHrlK68Vf94MaO
         S6uZfByJV0ziWyROFhXliiC+qN3s4cHkF9z2ZX2jv4fmocSRkXCJYZXq6gRIvLBi3nhv
         J8Ng==
X-Forwarded-Encrypted: i=1; AL+hErGMnei21flAuMMAMuVC0Mb9a7IMTkCVIv5PNjLKkk1teZRuuKbGO72hGUY8hCqUYmNZJ4n5XoDbNuuv@vger.kernel.org
X-Gm-Message-State: AB4q+uFKCYNMgjxMZojc5cHGkUjmBVN/LMOgW75r4c2MeuOiexQdOhl5
	VTKhPKDeX8HU9vtMMjhpe6Fbfr/wyiYTH3sCdz3lEy7IDmDtKbgDsZeVBP42CEtva9vvv+Q+QjJ
	6FGQOxCcjxi/xthxL7vyEpuvPf1wDk4WNCpKQ7eFM6nyaCZaHLKc2STkcRCqI2+xXJ78yHkHlBh
	UJWWq+rVxbp+8ZuoL30lD8493x3B+61hzr2/tX
X-Gm-Gg: AZFdTZc5O+XJB+bme/ceePU9S8jHhDJONO2PLCBjJmENMEgIq2RtX/Av37H0DZ4t6JJ
	DPIF/2GAnMRtvHyOg1nythefmA2sX4a82oFnpPbQn1cjwy4j1qBXG8lI+iU7HoCMXjcqpWEEl+w
	R5MELe0c63eXkIndsne40qXo5tTmKRpkbfmDKJhOtsGkvtopEa47MtIFeVlNRdyLn4lxgCbCo64
	LfhF7sjcyVuubfDCoR1sXrZnOFM64pZ
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f3f6d30b4emr48648355ad.45.1796751152801;
        Tue, 08 Dec 2026 09:32:32 -0800 (PST)
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id
 d9443c01a7336-2f3f6d30b4emr48647935ad.45.1796751152352; Tue, 08 Dec 2026
 09:32:32 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124010601.3995693-1-toddfreed@meta.com> <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
In-Reply-To: <DNFEMH96QA20.K1JGIG413420@gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 8 Dec 2026 09:32:21 -0800
X-Gm-Features: Aa3M54qF7lnbr_Zev0k97ghrkT_cIIB6YMI-3UXDG5nT2ymwW5ricejMsLUJYQM
Message-ID: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in cleartext
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: patchwork-bot+netdevbpf@kernel.org, netdev@vger.kernel.org,
        davem@davemloft.net, andrew+netdev@lunn.ch, bjorn@kernel.org,
        borisp@nvidia.com, cratiu@nvidia.com, dsahern@kernel.org,
        dtatulea@nvidia.com, edumazet@kernel.org, idosch@nvidia.com,
        kuba@kernel.org, john.fastabend@gmail.com, leon@kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        raeds@nvidia.com, rrameshbabu@nvidia.com, sd@queasysnail.net,
        saeedm@nvidia.com, shuah@kernel.org, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXyzlRHTR1UHSH
 swfQ7o9W/W0+gX+KwNNJPf+/mg5WrWnvePRxiiuCq3q195SyrjlcQNM6/Nbh/BrGXHSI1xgXnQ1
 shVoG21n1fnEuUzsdRi17WehqPY+AlurZ5bspeT50x28PgS4sJFyCJ6DhDek/FyJU4uOz6zVF4a
 58iBbqpgFXfR+i0OkypyTFy/TTU5eKfRr/mE+DNsTQKQha9TQ+D5Y6SECgwoERXJVP70Fej/A5u
 pvIS3aDGAbSl9yhmU0Q8C8De9d3Ccm+zUy444FvKvID7Vny1shb1H0oZigl7+oitNtTKoSmY6xx
 z6JrpeXXCfMqQWToeV2irs9uws6Ozv2Yz9bqFM348y0tMGEVYRy4cOtwqyc5arQL2i+OmZ8k3iS
 AAp9xo31Z6lA6/PK3ED6RQnOhNI9xf7OmdzbkXAsFb3td3OTWXqrqp6JmtHhFm4w9QUn95DvOGX
 KfxvDgWGnWdnEfkeXlg==
X-Proofpoint-GUID: 8rK7bDWJ_xzINyAW9lOM6ni5uyA9TpNP
X-Authority-Analysis: v=2.4 cv=ErpHPicA c=1 sm=1 tr=0 ts=6b183f31 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=4wVEM_QDFT9MArZr36UA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX5M1RmMzZgWWe
 YQal68r4GP5pGzoalL2Q1Hbee6PdggY3KSguD7bbfglpNX7A8nmgUOBjBymDTYAqBrfxGQ8d0YH
 q5pXkp5mVNtk7jizBMjT1GA1ivnLQVg=
X-Proofpoint-ORIG-GUID: 8rK7bDWJ_xzINyAW9lOM6ni5uyA9TpNP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01

> I fell behind on keeping up with later revisions of this series. How did
> we end up with ip6 extension headers should be dropped at the sender for
> all transport mode traffic?
>
> The commit message says that psp_dev_encapsulate() doesn't correctly
> walk the header chain, but says nothing about whether or not these
> headers would make sense on the wire or with the rest of the protocol
> implementation.

ip6 packets with extension headers don't work with transport mode psp
sockets was already the behavior. In other words, nothing that was
working before stops working. It's just that such packets are dropped at
the sender instead of being transmitted malformed / unencrypted.

Initially, I thought to fix the cleartext leak by making extension headers
actually work. v2 and v3 went that route. But it quickly became clear that
this would require a bunch more work, probably not suited for a net Fix.

We had some discussion about it on v3,
https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdYCMfjFnv1Q@mail.gmail.com

The drop isn't intended as uAPI. ip6 extension headers support can
still be added in net-next. The selftest(s) would be changed to check
sent-encrypted instead of not-sent.

-Todd
