Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240912;
	b=dZHIoJjVhZXzq42RLAtxgy24EeqyVktkTYpWKZGoFKfwQYl4J5bG25xe56Co3VS/WA/X
	 tJljvsDPQoGvljJZRfWJ50Ki0JlZbFCi0fKZhNorE3nLGG/O4CK1n0NC+K61ZbNY61eDf
	 /m0VdQZKA/EH7NwMJqMS3BuXyvKPjCEfp+awwNy5eogwDY6VcG+cFJbngrfwUi0J4NK7A
	 +xYzDT/lDTrqcKFSlzaUdZeAQQUZ7fOmIUt5tkM9GN05HgQeeMKB6KJt4VIUxr9Jo9iZc
	 VVxbLwVJjvGduk9aKR/BmkO6MMj8A5vzYysgaKsuRS5MtatMHlhD7zMErqEd6yZmXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VFnxcXaBYkaNbPB403IENC7qemrXV7DtTDhJXVWgYHk=;
	b=3mxEwjJelunSvNzEsv3KqaBIyK15TQsY+rjlNqB0pRxkA17aONp2wq4CWFHyA3U+fH75
	 VquZPoMx5LcTVvGS0ndXDpmLZMYP1vJ7iHyd5Jg3AI9jmbocIXv+XLFxMrQhP8X4WuiFg
	 yncbSRZDznMEn08oVe99kWKfuXfCQ9htjH+3RifIU+MXY0SvVU8NqCgxjMTHOekvns3dr
	 VWdKC8uu0mHkcNotx9mlZSFl8PAzLOrjzFwzsFdJmwAsvQ0Gc3hy+Mo0/W3LsmYtxY+b9
	 cWHHpXwPW90Y2H+L/cHzEJKcWG7tAmN9XGWb+iltnr7zCJ+jGMrd6ACHES6bCIg0Z/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bg6pJuz0;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD605606A681
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 19:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD605606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bg6pJuz0
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9497a167a6aso19857285a.1
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 11:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796240911; x=1796845711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFnxcXaBYkaNbPB403IENC7qemrXV7DtTDhJXVWgYHk=;
        b=Bg6pJuz07XyncPV0bviV07A4qvspT4F2SwAC3XPae2n9XaBTwRBaIR47nX+1Udy4G4
         WgsjDvZJd3ZTtqwgOcOmTwGoFT/CE2sj5tnUFRRd1qzq6Cea3lfgzHFQRAsr5kTV2tEV
         kKGsstDZgM3TNX2aQedr6iLgaeXjYcORTnWOW1oUvLYX/NtVraNE0DI39j9La2vEABRC
         aMlwsA89OdgYUc937e4pH7SBcrYThxhimll845j1kBO1S/C7UWeZzHqYAjhEDCeb9SzM
         Ao9rQUtSW6iQ8vgi4dh6Y9GwK7YouanPYNbf96NyJ6ZB8ij2QWU6vdeEpirit6KdoyGU
         d/1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240911; x=1796845711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFnxcXaBYkaNbPB403IENC7qemrXV7DtTDhJXVWgYHk=;
        b=cbvil3dZuGUfKeC0Sqsc3JNlea1oufuDtRPYQwUdikb1siXfSZzCrf30panc23356y
         HkOxnLKmuKP/B6Hz/J+5d2Fd3trK5NRAaLY19JT8vJq4/hMzim4B7JTVpgl3RelQqyGU
         DGA4tPoi9Co0GSol7nj7EBiZ4pEy7DMV03YA0yHE4jEl+GzpEUlJ5O5SsIb4b8fNIDaW
         qX+MqLsVgtyTjSQH7CFMazLsi3h2QDWvL6fGleKES3ZouSl00bA5VCAbC9JIf+fsikqg
         PmNAfsBgfwQ/jU1yYy4Mem2Ma7fuUKPqXZMisi5rrVAuFe9nsk2ffMWs6sGdb29s1B+0
         ofpg==
X-Forwarded-Encrypted: i=1; AL+hErH/GpIe1Z5Cbwk5dcEO4Ce+PYk8xK+mg6U6ta/+gThji8zNYLn5YHLLrAN+fIBCzrEXYM+1buXu3oDx@vger.kernel.org
X-Gm-Message-State: APuU4Z/qNnV2yURnqbH1LCdJq0RMcpxUh97tTrZ8eR/ZgyNxuQOaSbNv
	eax3sKL5jxeix/4gQH1TkYLnBAxrfzKAmfARRZL1RLMPvt/e2aOQI/PdIKIu0OogYAqnhi4fQUX
	lvO+bBzI=
X-Gm-Gg: AZFdTZeSGlv9q1uaEfhnDuFFUeJQQyspISG2Dg9eA/WrCZrObQOuT2QBEiBPhBKuzF5
	0mO/MhGbjRUJIy6AyA5fxs3biovH3hJmclzlXaGIUxz5QTf0DDg5oZvg3+slfOdyy+DraJOIKKd
	ihuuNdjRkRF/bx48+rqyIoqnG5LB7F5n7Snm49nwYyy07vdNg7eA0bLNQSxYkHOcVif/9BtwnQH
	UOA45LGGTexeZz5KZJ6h71nOWUjbAIOuw50ASbTiFdNWYODieDwlafbg4C6wA7ppLRG8LzQdqYX
	vY8fAtgvk5OYEW1Bbsp+R3Vwwhn5G1YNbyCgWEZRfq5KPvH8vMPI57a55Df5pii9ESG3z6T66dQ
	f0tSMyov2KF//MwsFxd48nc7ubREFKgHx9kUp3aRL3VQWhqG/5uGa6no2T6SIrKEfmQj9j/In1Q
	sytmv0h01ZZROsW2RX52M6LqMSfYqm0MHr4YLmvodP7N1Z0YUhrMIxU9zCcrDv4ejMXbO8v6DC8
	rhtMKLIyGVtqe1Tqpw5T5Obef+yPrVkxpqZxwPuXqhnT2q7vf3MziAz6Aodb33MoIpB1/xAVeRg
	7Y79CQy5zSzQ9tiKE85yMPtVeVbQBkO1jsRRti59gIGlmvqsTNvugNY/Sg31F4tIbsC8Qt7j5ad
	W
X-Received: by 2002:a05:620a:2986:b0:949:aceb:b799 with SMTP id af79cd13be357-949b357272amr7615322785a.13.1796240910726;
        Wed, 02 Dec 2026 11:48:30 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm3178625685a.16.2026.12.02.11.48.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:48:30 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next] RDMA/siw: Fix overflow in inline SGE length check
Date: Wed,  2 Dec 2026 14:48:29 -0500
Message-ID: <20261202194829.5633-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <63fd6336-4370-4f2b-bcec-1e18c6b5ce84@linux.dev>
References: <63fd6336-4370-4f2b-bcec-1e18c6b5ce84@linux.dev>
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

On Wed, Dec 02, 2026 at 07:18:50PM +0100, Bernard Metzler wrote:
> The bug is that 'bytes' is declared signed while 'core_sge->length'
> is unsigned. Just make it unsigned as well.

Thanks, Bernard. I tried that. With 'bytes' as unsigned int, the same
test (inline SGE lengths 16 and 0xfffffff8) still posted and KASAN still
reported the out-of-bounds write, because the sum wraps to 8. With
'bytes' as u64 it returned -EINVAL and KASAN was quiet, the same as v1.
Would you rather have the u64 version, or keep v1's check before the
addition?

Andrew
