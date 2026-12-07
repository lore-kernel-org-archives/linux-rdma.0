Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681147;
	b=jhydJ1fk3OfcuLxccCiBnfWJHPvD0LnX0cIteNUjstn807L5z8EyE0ow/3PvulqjFKlH
	 Z3yL4mF9fWxV5RIBhq+GsbleLrkwaQLdLYoPrqG+597yilXbEMFWr9wA3wGGILbeLangB
	 seb8nUnecc5DxBZjjV10mF799fsoMG+8OG2UjEARsuSBFTjOHtO7XEyNn+5Hw89wS0hbu
	 2LiWy0MH+WPqH5JB++ra0d5IIqJUSE6R/V8XfIMH9MFUBCOxJUkWDGdXr3XactnGaZBYX
	 29oD/HDEUJkBs4m6A58JY9A7nd0mbHs1a2w9RX7sANGlPEWVi+hMGSZkIdn6x4E/nNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
	b=x2mBO7NR/YGHmE3fRTvfcK9E9q8eM5dP4541qyneYY2P0GpgwPjeWu1WxJsayRGes8mw
	 qjrSLx7HpejtqQoM6wFiUdhy/uvxy2NJP0pRHlstQ+I6G8BoohMwRQ9tMVRf2PumbDA9u
	 Q2D35XhjqYb1H8m4+2TL3EccmS8YNE4XHi1xAlxd73dXhVucbYSMz7i0ZDoIv+Z5K96Bj
	 fgXBYbKIVnK3eG+5VQsS+b37deJy3T8AtInTf3hy2Gdp7CwmJz/MRHeuCrznhZ5n/RvXY
	 arsXCq1jqVU1r5uQXXnOfuKgJK9UJX6h7AvqTt7D4VVwnZwPrDvEbOw/V5aNj37962A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97F6606A684
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97F6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWCpM817019
	for <linux-rdma@vger.kernel.org>; Mon, 7 Dec 2026 14:05:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=5L9CVMNWhkc
	W6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=; b=ebCOLfhHCm87IV1THy3eXIlTzzB
	kYFcgafNhp0QI3kLt7fbQt59vHf5X37e8K73b8i6DMgey31KGedO/KsqP9LAqxh1
	FMBNfxEg+1/rLHA+iA7xxu+/pOtYAay6koVwccIK5GYPqzrRKiO/iBHa3qputY10
	eVA+XO/GX7Nfcc4WfHAhuppcO3TVne1RI1K8amHCbNlc3dfdl+6yci5yYFpV3s+J
	m3sMApFf9cSDIg62JB3K2tGKtjvvN9WcLgwP9j1xBqecFMSoFCt+RR/BfqUGSBWf
	kHqiD81bDW5ZP4ux5X6y7kxxIYR7GUabIppT6/1CagTEBlplYXAB+ZU1R6A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4je00vb76s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so403989b3a.1
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681145; cv=none;
        d=google.com; s=arc-20260327;
        b=eFvc/8XSgWOLYb1YNd3oyGvRK5VixN7GCj0ovBf1ps3GaWzv/7bBLFgxQstMZmguAF
         e03C2xCDBgrXyjDyTzh2mDRSAh5FcfuOTkLuzdkYEis9ntd+FywX5khi5nK4vkZsOE2S
         FVVbFKj73geTf8WP047qNLJo+sMZtZSGT1m7xXnGO2+oTyEtzsz2yL+sasyoqIbjVTAo
         GOl7wXCHXy7Jp8GzWelzL4vk1+7nMJRPdeoeXUokBU/e1QnF2NzO0fRshbV9vlClte7z
         N0+v19zVcNaSAUVmx50e78Vj7FySAgGdFCJF9gW9OtHB+W1LN5zJD8TRRHmAQ4VxLHYa
         EoUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        fh=ptVOQg8F+MyzcUm9QM9NZsDkl8sBuPqxnFHEZszdyjE=;
        b=Oemo/2lasFdHHlX5ZqCCEXqSBljdJEod4U68uS/fZChRcMhNlc1MPJan/1H1Qqc8rK
         IpgQhLis3xzK9xBqbsxQWWsc+jnrTAY3DqpTsTqOncF01rcbl+1M1w/9z6Lv8rBTkRRi
         n0NShTfzkVxiV3lxPD18HwGQWGb5t36l4KFlR72TPsVzTtmgRtYtNwvc3kvfOvHtQvp3
         u0nnL7BX74udRXrW2HkeVM2gXCifGWKloLed+i9/wIDSxEPmpaV07ORQcVbe/Hf2HDAJ
         vUqZc/rC/F9ht4fs0mUgTZKJAjmv/Rc+XV1c4QO0g1N6Ce2ialp3HqsWDXf73mv5dgX5
         vYaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681145; x=1797285945;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        b=yLvox9i2o0fpnxMYSqZ8lzCgR+Au7EcllbK5XVP5FW2ex/1EeyHRi+bfOnDM3OtkEO
         QcCRA0CCmyTBDMBmiIyxyhlmUBUjvOgfZzW7Ot5nNzOY5240i0RJcFzjSQ2OscLfoihc
         jKVm2aSByFA9N44OFkUjNwcCr8Mn0TplTYtvxnHc7XrhfdYG0DqlvxwTGypc+VN7oyUQ
         8kWtNIB5nAkrqgeuAHRp3aAMHAFq9yrpDxKAUr73cZzVZbJNbxfK/0YNRrzSeD/UAnaV
         VVZdplOiHfNZ/VhNrFf5qEKl47CFF/OHzttgvp1FZYHmoEjvmbKkMTbcTL++vlUH4ZkM
         g90Q==
X-Forwarded-Encrypted: i=1; AL+hErFPFjkQtH+/BjDXUsSCtQtBsy7Q2jbUuQbgWGd0LYHEU1s9j9C+6Wpux7mz4Um3KACpSta+KS7dGmPN@vger.kernel.org
X-Gm-Message-State: APuU4Z+lo2gVuWRHvqyq61O48wtZ1x0CZ+3rIWSzOnOa/wUAkt2Cx9cV
	nvnqfkEx9uxKUY/KzIdHN7GaNd6Dop9kdsDtcO/KX3R6W37lwZFkNCj8oZ/qtbDUTKpEtDBFjZw
	u6VvQeCli881Dnzr0OuBWs7+SwnIMdbmwAOMHYg/Bs0SEFNavYUTnRfGKSBV4IhGbfRE2nTuAxW
	y8hE2GB3/p6JsHpzGsJlAt246JWzFcv/sMMYfL
X-Gm-Gg: AZFdTZf1Z1LDWR4QowCZbhldzNKM9kNpWQsikHUAHlblxIzbpb0wCFdu50pcMc7SvxA
	UFww8a0RWsmzyOvY7R+FnDvIpiACKKNrHE04UDqDUyxq3fnepmwYVloz33jE0K5z6ylFslgvwd0
	zHdbe9x6bYVV+DAGemlJLqpQkQ5DFd2PfCs1PhKFg9mp1ya5o/LvQJDQSqLvpVt+xioFiQby1Xk
	CtoTQt2XPq2SSRaRXTKZxrbuoAvJhQgqoVADQIo8Gog9GkYg+w=
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id d2e1a72fcca58-8e39c2839a8mr458901b3a.21.1796681144623;
        Mon, 07 Dec 2026 14:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id
 d2e1a72fcca58-8e39c2839a8mr458858b3a.21.1796681144172; Mon, 07 Dec 2026
 14:05:44 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <875wxjipfb.fsf@all.your.base.are.belong.to.us> <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
In-Reply-To: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:05:32 -0800
X-Gm-Features: Aa3M54qjNSBjwYrDrToexW7uTg1Ql2cdfpmk-p3gxFdK-tkj5iECmeOMTxb7P78
Message-ID: <CADh2yMw6tQq2F8etkCkA=N7zk-mq3tNf3=U1=unpKMtrC9WmXw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX5Yvv5kFn/fwZ
 m4A2hd22Sd9yL7FFfCGqRMrKivhWR1chxGaMFWVvyL2fG3vCHeM9stv+C7uagZbn88Zbsa6NAaV
 7vVgzienymLHYq3jBUO7dr3sfUFDb/ZYfxQfx7SgYDdtwRAORexxCxga3s+QCBvcPBsmf8Q5llN
 7OvrLlO3F30KZ2KGeaB4J1MmSipmpU5/uNsML7CqxmcLmYOQL5WQnAqKwrNlYzKVv9rVyGbhmuX
 H1NrSfkBhA9MbLyVnjDvnn4dq9DXdQgN7yvnQzVKX2iXVNNoqSUDYhTLZiBIRKNKYEk0n6xQXtL
 5Ot50/SnAoL97J5h6xA1byBiR3ZBFqH6kg2M/EQ5TiGpCbYouycJWl8XERvsjZyAztCAL5ZyNsX
 lzlXpWCqexkXdfTHrXFtzt6anhtvBd2bX+snW/4NrZx8hJu3LuB3E7OUkCZ+sY1nBC3s9NOJ4zh
 XoefZ7Qv1xTrV9gvpTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX6ie9Ok72ijCO
 7KX+fsafzQAMkExf2rRUM4mgQ//JKsJAP/K/p+ydloivVL5TD4U7pkkXClwJ34NUMXg6BtOCwDT
 +Q11DkKw2T/NhmglKTiMiasZKXbceuY=
X-Authority-Analysis: v=2.4 cv=ILuXmQvG c=1 sm=1 tr=0 ts=6b172db9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=Yz_4nxPbKrU9WxbhdRwA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: Yu0VM890C6gDccm7qgqEuops0Y-1WODK
X-Proofpoint-ORIG-GUID: Yu0VM890C6gDccm7qgqEuops0Y-1WODK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> I suppose we could add another bit, psp_decrypted, so that kTLS
> does not need to look at the dst on these paths. What do you
> think?

I decided to go ahead with this. In addition to keeping the psp metadata-dst
check out of the ktls path, it also simplifies the "once marked decrypted, make
sure the packet goes via tx on the psp device's netdev" checks.

The bit is skb->psp_md

-Todd
