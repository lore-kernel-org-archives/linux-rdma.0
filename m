Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684199;
	b=uMirP3Iej64ttFrtP8a+WWrHaGgYXeoyzCl37zFqEZgNIekS0Bsm6Tp5P2JLvHgXlDqk
	 +E299GU8B+07vJnn8wI+wp2GVIYR9QCqU3MCJZk0JRs+oP097Gqq12CYR7M3RnvQrrkZJ
	 6ZdEDoXb/wMhKylh6ykK5CHpLZczMQGdJ8Ht7RmNxEam08qVD2En0ZnBUVRXmeY6y1Xqo
	 DnyuP7l9mxSJVB95+hx1kiW3c5dSTd6da2KYDe8jsouty6EHsvbFpg4ZCDC8/qjYxfYqT
	 rzZ7uy3qwFf7ygSJtrcqEsCLhLFQKuOnI+TdjW+VUl2/0Tg03kH70c46RpCFPy/0X0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6zN0n/8=;
	b=KPuxHKqoa8QTH0cFtWYT4mIYrMqo9QWCPAj+C4NeZDWiFOMJw8Y7umtzkGodm4Zb600+
	 /TJDVLY2slrLjPyB4KWsXwJ2ZA2h2/vCsxziKYvM0TWU1nP62sT2gR3BPDcd+VvhrdDY/
	 tScWgreBNVllELsRHWtftZTx3/ymTxY77eFoHU0XFeOTnWu+wTVR0Qjc08wh17MrE2tTA
	 8/eu8HoFzSbtjkngKIe1uK9EzvW5DDwaQgiTqf151bIYZRAIpCMkBEYxlvXeurkPjxA6y
	 97gRx61rMOEtjqzODk4YEsjecXzzi5k5xFrMilv3NNpqhSbiWHpP3TtDIb0Fn9/Jubg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6033606A33C
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 22:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6033606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVpjs2971575
	for <linux-rdma@vger.kernel.org>; Mon, 7 Dec 2026 14:56:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6
	zN0n/8=; b=SjFCX9jZ2P/i/s08BSz7J2dw3y8T4UMDmWVOqf9YHF6UHv2V/yyxe
	i8gsVadm/7IGDSEnyyWQErCUtk1+0boVUbzgO6JD5QGigc2x4QbR0Ik5URhwcL1a
	GF+T6325QczccG3JTMI8M8uCeRn+qVbNE4oPAltNyiz4M4Y9Z54nTfgQcWggLhpt
	kd2X4OjcbayDm5m+TPjlAHqQEnmA35kL6fyh5G4cI8ygannkWTphrKWDME8jq8pL
	6aduhkiWmiZhczkIOwFLPlXXN630jq64UcC6rUO1rOgwTIjmi+fYmgXuaojQo0IA
	oiUobTpsdsSw9G4wilEshWv7SQ0LBuCug==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jceysnsm6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3cce972adso176413b3a.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684197; cv=none;
        d=google.com; s=arc-20260327;
        b=b8/cAUKTKr56a/IYtVnq8f9d2MDftcmURV5xAceTr7jCzlY0IwR+y289+GM/+6ZcYC
         12CkKdC/dRVQzzkFySHGChHkNEQ74yfBME2f33SJ/FD3aCRGPdPj/tgyVt3KtGdGpT5X
         Pj91HZIPQkYZZAbdmSHfuO/s+PgOMYWvBGgv5LMWhUNKXelTquw3s+j1btnnMlK/uNdQ
         lS9wpVRcTndjbIikWELeY9aVcnxGbRUGAV6XL0i8ht8jmY7HiW+ARilu0DX62/RNmVZN
         hIXkbaSww/aNoQACk1aYkBy5CGyk9KFuXRi5iUoqL+c4E8y71/iTgKRYg9xgAMkjQJsv
         KA5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        fh=pBk70+ZDRGLkRD1tHSQZ0jslXsqkmWZllIZmEV4CpQs=;
        b=YCKDTtyd24LT8L+NkOdoFx6J0A0XEzmwVoPsJtEQYhodqIV9jkU+H+BcUzm/f+lvRQ
         dg1Sk3zCitRg86ZxtUcQbBTXtkzWhkRUGAAA9KPGWNQ7yq/ZgZuItLg8+l8Yp0gy+27u
         /mqlTISobN287DeqEJmT1fha5pc/TtxjG7EXnkLDMwYHiX4/2pZd0+pshaVVAfy7qfrP
         Vv16i4eiBeG8UvffdJV1MIYo5gOyvgmGY9r4wAAAY8Fv50Tof2ou1ngdUXvecVfo6C9S
         oRIoF51vcV+qo1cd3oqwkDDELDmlLupnmQCE7z2qPIPv2jhG/R1Rk7i2IGvgzkf0jRb9
         KZgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684197; x=1797288997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        b=GeqdHtKuph5PgYrjp2gMjA259a6F3BlzGvKRO+P3NvpHaTLlCMk42wy6n/JgTmed9K
         QZ5YTJ+As51o+dGHglfqCzXg0mmLrTpEO+6+cylEsJ27XLwagiFNoYjBW8F8LgWVQcw6
         uNCdtAjTsqyUEYySNeiYSlKvquVU26wo+q3lGljgyLOWwn+Gp672c2Kb+L10ztoqXy+j
         uwn00N203Ssg+NYTWK8Ec7nl6yF6xNx9iZMnG7pqK2qpltQ78Ix3LwwmafyWlgqu6AzK
         mOQA2ocReJbQcYO6Ukx76gWBCvVB0+rQw2Dp8hHfrlF0AaG5OI+gMgvj/hfQkgENkknj
         Aa7w==
X-Forwarded-Encrypted: i=1; AL+hErG48dyjtMStDUNPAC8cNy9d3yRThttEyGifoAtOccUDGTt/dLSDQ5vTke+zmWmkp26FUAdUWXYCJQQh@vger.kernel.org
X-Gm-Message-State: AB4q+uFNvr2YYypgzfWrK/NykqH48/j0xCA8Z++kglMIhc1ysRNLHr3s
	0GIlqRj/9ZSoTPmWY4Hj4XSSm7EDbIUWgNqraajIou32XjloB5ZkaHEgIMBwgXixp7awdcsGmtj
	Ih9cdjRjYCYuGQvdD7bUzqXD+aK9Nso6ZWWS+vstD0IPeYcNWwHGRdDQHxBQUEVsZu5i4u/6bj6
	E0RPZNmEApSxHsxawarKGkIuqPN9KloQeMHXxl
X-Gm-Gg: AZFdTZd094N0uXWr/ezSOU1cSSfnaOnqRqUWDXxAT7oCuChGqd8QCTw7wNuwBMfvg5p
	/eA6fQcilLD/OsgP1RpB9qNc6QvD8NlJ/uUjQo1NjIea8lgtmKjsY2ByuXoUW75t3DsXG7B8XwO
	M483CuctO7klSlPepX4YPh6pj3Vax/Id+SKH4NimX2rQyRXxQo1mjj2zhPAqiiSy7YgrpClFz98
	UsiNo7Gm5SJ/Q6I0sS1tTICtK1oeCFtT5kZjcXEzjuka+95ZXs=
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id d9443c01a7336-2f1b9e6802fmr109070385ad.6.1796684196873;
        Mon, 07 Dec 2026 14:56:36 -0800 (PST)
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id
 d9443c01a7336-2f1b9e6802fmr109069865ad.6.1796684196292; Mon, 07 Dec 2026
 14:56:36 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
 <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org> <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
 <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
In-Reply-To: <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:56:25 -0800
X-Gm-Features: Aa3M54qv8aplSWCNPNLZES5mfAlqe7aIWlzsMpXNJMaYc84lTQ0As3qqcAuZNzU
Message-ID: <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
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
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CM2/zhrD c=1 sm=1 tr=0 ts=6b1739a5 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=-InJXcIRDh0R8VYYLBoA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfX/1rhkj2qrqSJ
 rkMleZJLatsDsPNa3dIcebtvOt5BRxhQ7aEQv+pEid4Yfyt/gbPn+17/8K/2oFbk/YSr4ZHLMJp
 LUderQwLkULMdhSaNVe0a3Wi4zdcuhw=
X-Proofpoint-GUID: uaRzUvQkeXd5zcY0LvcP35it79qa2nzh
X-Proofpoint-ORIG-GUID: uaRzUvQkeXd5zcY0LvcP35it79qa2nzh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfXx9eNWuTLbcr5
 xDaTT0WLAibFmxgWB24kmngx6waHPHuj5aq+sC22JgAA5M1XGUfZNyLOdS1ud7RqMTFg5PkEoBb
 VWnHTgI5NeqUvESgXeOuv3SvPrnVUaJCIOEcLc6QVJVB7VrORgRo9Eg1GHc/pDQqMHiQHJJ2B1p
 QRchQdjxsTTi/50+3JOhHsb4/OrzS/FUk6iGnn1L2O9Y6ywNPdlvbch3TYt24ST8F0Id9pRQZZr
 pMPTM1ABEzE3M71iTFcFVlHDh5orM6K3DeT8mJc0p0UZZ3sl1OA41/KZnW9n7avTAb0IR2U5azA
 vmFjNuNnWCBWEKS8fJCwF6R8EWhLgQMYaHZ+MnbomCYnfYZszZnbW5dTg92OHQTO0D+ptViZe1L
 O1Q0L3fqrAHo70MlZ8qCGuUZFVIOnHjU5qGXUPnuBGMViLnivn6b+Bz89FMMZngcneQFMx4+x7c
 l24HVlbbPvDjqqwMTkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

v4 is posted:

 https://lore.kernel.org/netdev/20261207224731.1740952-1-toddfreed@meta.com

Matthieu, the tc uAPI is the same in v4, so the iproute2 series doesn't
change: the patches you re-applied on Dec 4 are still the ones to use.

Alexandre, please go ahead.

-Todd

On Fri, Dec 4, 2026 at 10:17=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> >
> Hi Alexandre,
>
> On 03/12/2026 20:46, Alexandre Cassen wrote:
> > I propose to prioritize Todd series over mine, so I will wait.
>
> Thank you!
>
> I just re-applied Todd's iproute2 patches.
>
> > Todd: push yours and ping me when I can send a new version of mine.
>
> And me as well, so I can update iproute2 in time.
>
> > Matthieu: Does the history on my patchset will be preserved ? (I am
> > terribly scared about Sashiko boy :)). Will I be able to just sent a v4
> > and the rest will reference it ?
>
> Sorry, I'm not sure to understand the question. The mailing list will
> still contain your patches, and the links will be preserved if that's
> what you are worried about.
>
> For Sashiko, I see that you are replying "same as on vX": don't hesitate
> to add something in the body of the commit message (e.g. it's OK to do X
> because Y) if that can be helpful to other devs/reviewers, or in the
> note section (under '---') and addressed to Sashiko.
>
> Cheers,
> Matt
