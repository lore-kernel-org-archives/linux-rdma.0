Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240112;
	b=tu4UiBvQYzuid9DMysw/48i9Cj6w69CQK7a9Jf/SyzdycDVEW/OftF5kYm3FYKXWnDUD
	 WhPIEHmYUvP0ppBBQ2+tgxAnEwF8JMzTGg2KaNgRAjGG1SZ79lqE+0nNv7jYQGYgtHSJP
	 7CvtYF5IzIEP0iQ5MvHZaJ3f9U6zhx5oro0oK+61Jzoxou/sUSMYG3z8eiptVtqtmi2t+
	 pa8cSxs6wu9vKgfbIsHB14/YpLnMVZcWrsTL4Un1wiEyFtCCUNYLm23NXTkafNs2VicGx
	 H1mVB/pBtSdMD6Ix2xuy5+KN8fTr02bs1dxaYaoClaHu9Dk4REU4YAclDhIUBWgLqvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
	b=rdeZ7dA/sU/pmVr+VvlbtyS0XUP3ya8wY1EV5R5sCQ+lvbWkFTCiaJ0+M631Sl+J37E7
	 A7hJlZ3e1cpFw7T8b4zMf440XgA9gSw1pcWzXomd11yTq538g43JYPC3gzR2ceuTIeSjo
	 Yjr+BjJQ8sKj5ihWMymrvIkemgE7ABvDaJlWKsR2+GB7CMUTAGVdsRcp+UrIaccPshu2z
	 X/bNtAHqxFqF7MCIRH3Wv60yBpeBL14uBRufJYPXkzzFR4XnfKRGtYM8Z2v7OJ2ZO3zT1
	 gRRvlsz971Has0m4UT8BPIVAmO2lkZgy5U5Ap6q+YQlVBKJEL99aH8tbVSVfKNhCAyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCF3606A332
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 19:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCF3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItaxJ3977679
	for <linux-rdma@vger.kernel.org>; Wed, 2 Dec 2026 11:35:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Iz/LSf0foF/
	yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=; b=VoiJ4DgVV4C8D8F5pCLWS21FOtB
	e3XuQ/6ikYeiYtZ31zqnCKYOjmkjZokM/QCvy7pWWS6wgTnpl3DC+TM9BOGVZpV3
	L08fPSpReW+ky3trbMVI0pbOzY5P/8zHneBEe09uyNUUFcuhU5tgN1PliEJShkwk
	gVU7WnvkCKmrjxuGfkfzzUxgMlSzX1euqxZ4WYoAy+pohIS3oIwNSXZY9m0bnlUv
	ZbHUa0adVBe3jFLdzS9be8qMzjkvqqBujLapLekI0s/cDPv5zbyV6ntkhcSDEG+9
	zkkAHnUqNzXEflG8bycpKtgzYrXCEzZqbDVckYeS2RhrIbuQPkR1ZAoXOHA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9vvmkv2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0467a525eso105528475ad.2
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240111; cv=none;
        d=google.com; s=arc-20260327;
        b=llpHaGLn9p6pnLDOLS6JkkCh93uQDo0Bb5MZw/BZkU+DA0eXr5dulZQhnYlfRM6+Uu
         cs4DmT0X8NlTxr40LHLIjMQSNKlnbnjqkZQEd/s4BWJgjwBfwGaV04dk+lISS6fQ+d63
         tLUsqXTCDSjGe6UO5lk54hbvBmWGjmnCLxq1G8mR3Nq19cfXYQrQQokVAMqUXVE5c/Ur
         vTLj9o8g4cdG7rFukBPKn9DZkjw9kpuR7BYsqHEEWMffhTSSA2siwY0UT1AmrHFoe/Xe
         B50k7WyRP8IjUq+SyDV95rDX5E7OlYHihHeEJQ/gY8zMNK65a4BSdG+SEFd9IXnVoFVV
         ETkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        fh=P3zXdrO8jldfVS37HHESo5k8M+eRZg9nWGRbwgLPrtM=;
        b=Do1QB1KBeYa2cudYNg186iRZPoEkNJCqzELrGOV9czV4Ycnty4E9AL8XN8zaU1j+4P
         odr1R2Nha9bdgc4KA4HefmIYSMkxdeZniWIX/C+vPXlVDOqjlWGjTCQV65XoytfPpUzQ
         uTNW/1C/FUOJo2D1SsTcC/DHvU7qDNuIdrjwGe/tkiG89cerTE9otasa6osSlXD0K12t
         YOU8YfCVWgQgcNQejt4jxU2nffn7nMoP5yfiVsswwdZCWOxlkoQEph0PVbjMAhpeUenZ
         QGswoJGG/7Z8jeiE5VQfhgCp7zoluLtMmpPPniOdm/HVzqkumBLVika5Dd+aN2B+NLD3
         mVlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240111; x=1796844911;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        b=KnCUlSJVSzUHOJj7VYbNtvbAZ81LfzYXn7dpa+Zx1Ckj14Km16Eh6Hb8TUAM3i/3eU
         peeXFa8cZVQ6Zc08Nfy17zHWmRHuJqLssYoLKM0izNhw6rL1J73P8obvxL5wH3rNp62F
         xUTx43eGz+Ju3KtiMl9eEJKmpBi3dcIM7TmOOx8Xo4xYprU022Pgcgwqd3ngENwa9UaM
         5BVYJnMTJB39esJpIbmj89QaFX3FW3nX9WkgqeU4/Wb3NBVzrS/PuryxWX6gNnaPIdkw
         M10w11wFj+N4b3quOxk6Twj7egpVeE5fKG9sf6GuCUz9kHEziG3JAYEU6DK4HeOyIfpt
         z7kQ==
X-Forwarded-Encrypted: i=1; AL+hErF5vST7EtD7QU1msznD+I5nqPESpMDu8clJQFjimxrcUcmYlukTqrL3gmF2ALLP2gP5hGSpx0jmFuZX@vger.kernel.org
X-Gm-Message-State: APuU4Z9lu9G/vns4kXQ0ooG406wkcyJHYPNGZBOdGNi1EMXwOHNsIcji
	PVWWC1OhDQd/e6j/XFB1DjEKMu0m7QGwjOJYRN7NibP52Bai7syK4DUYEDADuqXF9nNZjWmZ4Si
	Ln9XP3HFnuC7rg7O2JXc2JbBeir9lV0ztgqo3KogOWlZyRLLdSwTsfvj2mPcAOuW6Oi8xxB9yY9
	/ZMK72dck4+IcYv/uUNUTAeLCcrvJK9+/w7En+
X-Gm-Gg: AZFdTZc8HstZc4ePdLCRZn0vKXJnwOvvaBySMaMcxuNrF4OCQpE1Y3baFHORjVTZ7G3
	W5jgeripYzciLy0FkFFkl455duJf3JQFMhqO+ycSNTzLmrW917IWfvEHGFjm9J4Cd2Ewl+yibVd
	alNTr+wltEDsOp+Fp2LPAP/fCy5LMmXytWu2M5Tq+Td79+8596J5GK6xJFnrTlT/qBW1ZOXy31P
	USjl7uxZQGMfUlqk6Dq8SvK201cx+5g
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5532aefe8mr16463499a91.59.1796240110383;
        Wed, 02 Dec 2026 11:35:10 -0800 (PST)
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr16463469a91.59.1796240109851; Wed, 02 Dec 2026
 11:35:09 -0800 (PST)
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
In-Reply-To: <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:34:58 -0800
X-Gm-Features: Aa3M54rd0AhZmIWpxdcIU-fmniBzoAc4OMCUjovqE5NinORmQzO6sxx8n4qEIwU
Message-ID: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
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
X-Proofpoint-GUID: fyB2DHyYmYqLSCOeqPurz6y5Mti0Dqym
X-Authority-Analysis: v=2.4 cv=B7csQ+tM c=1 sm=1 tr=0 ts=6b1072ef cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=p1wUJ0lWaTvTWQNEsT8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX7trw/eDThn5G
 7IE1ow5/sGDfgogwOvNf2QfNu84agRQKwckwejQoPVKy8IzkaHbehAamkdIm8DC6lMwnwhqljmQ
 N7rdQ/SXHvii1cWZhlPY9rqTgCIHYzQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX07VOhMwetXq2
 37YATvhEWImfeecc/b2R+/0VMrk3UD9pIWrca7P9a56vMKPOEUpbfckpu6voORToUkG7mNz7A8O
 DyXlvsOQsBjrhVzaZ8bkeHkgBODGi21Mhty75Cf0nZCj4omzrkIu0zv8rBk9WCY0R7cZqq64Oxf
 JfEFLPWweThew3OYHjSXMPkT7YL8J4qP00NG1PnHCpJB4j3oAC0+DgJYcRRdDkX7yqNOEXsoP8i
 TNb7VkolTtyxV/igUdO77py8mjnM4eMCirpRr2iHGXHRheSth994r5N/9vAfB/EAgHtRz/w0nc+
 z+6gQIKeOPUlrWvt/tf++ZCJbIC0y5zTOsDlqyo0+3gqZ4uSKA5KKVGDq2FGHmfgz4mgu3aLkG0
 57nT8cO6XHGpqzU1CTWwY3vwLNbny9K0fwLdJDGjAfnHbi5PmhdBI3iqRk2uphVaHrig3wHmwtc
 23Jrc0dRYC/6+cH44MA==
X-Proofpoint-ORIG-GUID: fyB2DHyYmYqLSCOeqPurz6y5Mti0Dqym
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> FYI, this series is conflicting with the one from Alexandre:
>
> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>
> Especially in include/uapi/linux/pkt_cls.h.
>
> It would be good if you could sync to avoid such conflicts: for the
> moment, the CI cannot validate both series at the same time. The same
> conflict is visible in the IPRoute2 patches.

Thanks for the heads-up. I've applied both, and the two series are
compatible, and can be applied in either order. All of the conflicts
are additive.

Is there some kind of change I can make, that allows both to be
exercised in CI? I don't think so, but please let me know if so.

> Before sending a new version, please ping me to know what to put in
> place there.

Will do. There will be a v4 of this series in the next couple of days.

-Todd
