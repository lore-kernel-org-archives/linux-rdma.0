Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743175;
	b=0VujZ0ONc3/Wya1fF+xDjrcCJH/Ux30k60ukU2t3jRe7IU7WLxFkFncihmgDM9uHGC3D
	 HRPq7QVABtoqT3fzLr04vNO8a2KNXIVdjeik8DxZbrhol4TkJcoN7ZQsH4YwrzpoyMs/S
	 Wdc2sFEaAjzrV2MZdC0FvAeN6TNm2lGXaTqjz21VAVxKl2PFCGJC4BmoGVslDfKLaPvRc
	 9BVt6AoMnWDOIajF9sangPifXxdESLE3U56g/1q7GC1lcSnE9IMdopXAcoisuHxTYkSPQ
	 4/rIIiZfklnu9yytcuvcgwkUK2RGLQ28yTDGe5A3wvElxucUZPEMAazsDBtecqUDfoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
	b=lycKXXvPZFy24czCowVRg7W70aPc9dskpYMIZgswQGaZdB2WWWMctQ5Op9QAlTJ3fgtY
	 2Y6WJk3m7mivSt6ND5a7cXvgGNog1hl2QRfACWXAxqDMiQ2Lq3YTdwVc+KmwA+bm6Mxf3
	 Ri8UHns/ZXmJu8Ewhho+jWqcW8IKhLec8ErO7/DLeHNwIRZB9Bhwu1nUAkkkNd8w9tDex
	 WDDUaPY/Uaxr2Rmp+bkSqN+0IBxWupuCoIsDHNAZbvwM16HoKZCSJS200o0T0nRefSnAJ
	 NlHWePbU4LYtI/dHgunMbos6AUHCNW7CsJ+3JQCteUXdnWPK5tOGhgoHqqvjjHxt/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=swVjgWpN;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A6D606A32F
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 15:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A6D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=swVjgWpN
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-387486ad5abso8404122eec.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 07:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796743174; x=1797347974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=swVjgWpNybSMYqH5+g6vbYkmlDexyNWWSndeQS2hRbiNwLJ8JWXw18lY8CwRHXeOqZ
         8Wkv1ckBGygEJcf0PBIhTPsCbuGG3IrdEY9jMf/k/db4WmJWR/t/KmRSodHxQ9RW3d1E
         fH7w4vgUOZlVclwu/FyNt/MwX3m07bVCOqgBfr6YmNGjU7cctd93RULvcBnKQ2ToN8nz
         imnQbVyKZ5PbgoPBgpQOD+4KGluEL2vVbC5U+UZbI3wZ/oa69h5vwlPEG4aJT7NIb+Pe
         yRmboNq4wZ5ue1UmdGmnypXyTzpkeImTjgC4j2G3IQM2pn/m3mdrtpJ9OwHmEEq4jN8H
         fqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743174; x=1797347974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=HrNfFKdwxZSWI4IBsDHnwCpzqvXF4npyclMER9IuL65osGQ3J1yi1JZWHMQZBxErL8
         LqNnUuSabkJi+ThAb7UCmXgOptrDGJg8/D/oEjPeAy+aB/SMVnP8EJC6R4wNz+CT5xaT
         xoWjYIytsC8b5waVa7sIhSV6DticT/Yb3wssM8wu86pL6yHlyOcoH9wYjNK2iDgQ0h/3
         JpyAQ/3na/XFo8qAI4g3LOA/KKlQ4xgpb4n8vzzrD9+990KXnhHd4STVTxB8yrhaTv5F
         wfBirCaQgdyKvI9o74UnA0pp8U2z7SRKlUMul+YHhR6yjW3Cj4Jt7uFDcWa7cKM7lM3D
         gzqA==
X-Forwarded-Encrypted: i=1; AL+hErE0aNDLmy3llOJwL2SR1v1vReM9ZG1otNjmL8s01O6GGFfb5EOqWT7lFMBfTdXoeD+h5oMzEmHsiXYH@vger.kernel.org
X-Gm-Message-State: AB4q+uHSamlxxpCfceT5Ivk8GgQCo3xOGRuk/ooV2aZ3F81pQoZIEiey
	0y2eyJ1tXOkEWuG4QhjZLzH28teMkth4lhzPya5xMeZK8sZDRcGc+g0jBApPcIdh/mHPRRk2/xz
	w6XUPpMi54cxifb1RVmqelbWd2ffblFzbqscY
X-Gm-Gg: AZFdTZdBRStDWYGBXrbU2GEv9yJr5Sf4HQSowI1VefWKRgH56jwH5GwLEARlNu7YgW1
	9/m/LTY+KYuPsMQ3rLbAXpKZ4FENdjXnsF+kX/PWkGs2wp9qCFMZU0R4mhWgJWwPHDKwfEXbrSn
	tQmdTRSU9SvEdMKBwJwVxofNw3MWOfnNqszyVWijzkoo5IDQGgoOSPYXvkxpsVqPds/nUeVpZRq
	BIk0bZHpHASa++g5MedI2fCa6m9S9ntnEEtXWhaNWEE1C1B18075QHELC9DmW3tu0ie09FRatyz
	+4yUfal0Ne62p7xQtvAVsFryEv1yN0vppIUYYt5X3IM/+HrUvhXT/lPgggeeupOjWNHiL1UV8pl
	HzFeu4UUKcQUV1mXQX+K7QTrDl4tJp0g4jXvb/ug=
X-Received: by 2002:a05:7300:d0b0:b0:386:b494:864e with SMTP id 5a478bee46e88-3875218f964mr13299189eec.15.1796743173389;
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38752205499sm2265121eec.25.2026.12.08.07.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D41DD34028F;
	Tue,  8 Dec 2026 07:19:32 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: idosch@nvidia.com
Cc: leon@kernel.org,
	jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Tue,  8 Dec 2026 15:19:32 +0000
Message-ID: <20261208151932.2667279-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208144734.GA1087364@shredder>
References: <20261208144734.GA1087364@shredder>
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

Hi Ido,

> I have a patchset that solves related problems with nexthop objects and
> it can solve this problem as a follow-up. My preference would be for you
> to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
> prefer to wait - while I solve these problems in net-next (these aren't
> regressions, always broken).

That sounds good. I'll drop this patch and the selftest, and send v3
with only the RDMA patch, pointing at this message for the IPv6 part.
The selftest in 2/3 is yours to take if it's useful for the follow-up.

Thanks,
Tim
