Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664184;
	b=Ud+xdUFdExjZiiLWw6zEujFInhFjRiuewYLeA8ADFzk9NPJ8RooV5gp6GMKwVZM63aX6
	 hbRu6C7rvRBKZ+PY89hVCZZcO+Yyz/X1xP9VgmEwkq6C/UGSHVs9i8bLLXp+SuAgYegKP
	 k+MZg8qQ1yoa8EzMLF7qEYXmfHVtNpq8pwf3ny/70x8n1laFqY9ctKit7Zfo6gVyGgxNi
	 lc5W3sw8vHJXwtqK/FEZx1kKTsNUfNyye2sWZBdRCS7UqKeqccTcBBdSueyM+K0VD4wou
	 qXApMTq7CX1YEJnLZYdJcwDYdHZWta66roVGNqSufsCVjLD5uUAIo2I/5oZTsrRxoZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=37YsrQQrlfW7ZXqrEdUB4JpHjQr/iXKn8eCDfLCkYY/EkxfSWhO6+9PanZR0cIpmDn5E
	 bdkPqNMMcURFc5NLpIClGD/SE+5VSXrYe5OunEP8JN0YBDUKK/ffw1yP50B0hpql2Rqil
	 CMmZTqiayyhkfgW0eH2rzROHWJgHIFMibp7MZW4JidGiiHdQaDOLNV3mW5b50BhmF7f7n
	 lgiYx7P7/bRLpNOPUxej2iYc+dDqUpDPOngzhjSg6vahJW54kAWX31yE2CCmkYkIEz7zK
	 4uj14jvA7wBoujYMccYvUvSVdNVstXkw7QvQzXBYAeGFMwpZv5ydnEbFNXo4cyG2yGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cfYE8X+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A26B606A31F
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 17:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A26B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cfYE8X+M
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-716c0217635so76505eaf.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 09:23:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796664183; cv=none;
        d=google.com; s=arc-20260327;
        b=kfqFDFdWGSrDPU989Clk/dTzl+Xg3E+rppg1CuiDfPOqXHMS+iCt1dpgmXamMtW/oo
         wd88u2RkQLJycDmDDOdG5VX2A3n0ZkgBOSfYWaxjSOeF9AFQQZSSAdDRniGqQyuIkVEP
         FCLSHRbDOskRkC+0xNuJMoMPXRkozcYExJif73wBXE3Y2w3oYCt88MWRxW7Nz3BEGiKz
         tTfvFvAtYK2sYEPHcQwmdGX/JQy4jKdiRNu4gpHf12Qgqd1iz8EOcON/4wo3y8pCLUj2
         ghAnKO/6P6+Mlpc5HEhV72tiuntqkeO2/XPMlEF9sKGIjfVvVpBz/BpJheESTxOgV7Ca
         Y51Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=OeaOa4tuDSs8ilGp5qYTakhNbKblE9yH+aIwTLndL3s=;
        b=rSy4Sugy54qwHvFV58VGImIiJEUZ72SRO6j57SM1f4I6+1dyMXNKxaxTGKemJdlkJ7
         0VdfTzzpeuwRxebMiNvYftlDTspBnYUcQdnOEVzEcyQyvJkVvhJK8RDzA65d0FRAj3Se
         dW1n87Saaamo5VQRPaLhRAugM8jXADcvnPR0ieY9+OvjqnSSDqbpdPOJWmVh3H+6fghB
         fVlF9dW1kVTQ2+VmFb7532YrkDP0DdXRmui4gAsWrbZ6TJFS71+xhqgeudNWkMYkrjtH
         MPPbDvY3uF+N3FjhiHDVtQGRdCXimZpMGInXJ9uJRh/czdbwU2HmpW3DbWrGnaeUpvBz
         VyDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796664183; x=1797268983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=cfYE8X+MfD6mxMi1MqC9XrWxct6GVfQW15Ht6FDmnmUYpAJP8knD55Sp4vNz86JImx
         edrbpwUN4I9ItYhnepjSh4SKEeHLW7vojL0Hxe4MHqxdQPUUTNnWQD3HwVAKPbfQqfyZ
         Q+GYrsF1zcur2fDCEDkgaKRjAm9h0n2mpH5p6AI1Z+8PNmsqgd4VLZEKveiyESWAKtQC
         I37OfyHhtZBHBI4gfI4JYAtEG2tt/QExU1emPVLIqalaEFQVzRAksji8BobfXkUKvvQ0
         bbadByNuVFv6BDPXrI/HNOkM24Wmmo8tj0zlJYWtKu6D7AfQdaayfC2JhjpEMeOtrbA3
         L9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664183; x=1797268983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=0+mQWyknRLgC4Ao2lLS7PJ+CkqafM9yYO0o4HtFtRnAQTh8B+Id+ZN3XltHnytp49H
         e537HCaM0pps3v+qIKpn1hWF9oRVeRElBwtC54joP0bkfmfRieZQ3lZiElnpU2o863iD
         nzzmXR8YCW2x8DcCY4lF0Oi4DEkDc7Au7q1cpuU3eFqSZqD55HXyP4Dz9Dh2WAQDXhy2
         Lrvq5IoJOAcr22gx5NgXVEcliWj/TomtC87uXDRUTwMaX/YLNIrzi7VIoVkMCH2Y8Lfb
         gViH9TvBBLqhG3YIei8NObrc5cmtu2gqiRpECxVvfvW2y8t+UYs5LLhrVwF0SJgbB1pj
         wnuA==
X-Forwarded-Encrypted: i=1; AL+hErFh4ub+9CfLwBXVWbjrFw5TCCldqeRptvE4my8IHNnFKF5MeZA7Ohzl4cbOaeaIKc3iWcuH2ZB6rqHA@vger.kernel.org
X-Gm-Message-State: APuU4Z9+kT4JqQd+FIpUk1ZFwsrC5qnIXPgk/IKax7UZgcHMQsEIVAW/
	4HlZoYkFCD0k/OBSQ+kiQnrvcsvm9LHToroBOhjXP2UrcnI/CRcF5Web1Aur4JaERQCfgRbcUKr
	HWI9yUzAgj6qBthqM7iOWtbLftbCuzLtLatmLFbg8
X-Gm-Gg: AZFdTZcHaNvt+7jgZsBlg34NM0nKTV76YuuYnmlNeU7xgLWDIQyAf8AMm8EYDon+cBR
	PdfT0kOUnWO7VCMZH8q3bF0KESkrwWdfrYDzlEbUgqziVbMWTaftumlZNKA9dANn4rcsxypkTaG
	PyVpEgCOiHY1CN+zzOUXAo6xgRLhmfJMfMhZxnrFV30O5epHRSty8BmVX7zwn29MRDtGeGGGHPp
	xbhlCHi/kGiLHse4PcaE6mwGCCNhoHWV8M/4CMBlxnkzmiyMNF78J6qDrOhQ0MkKRCCtatTy15F
	JHiuLtnroQ7Se0Rgrg9zjuhyL7PEn2x5xjXnhAkp9Qa9n368httQvlzBMQrf32lTS3z07kGsOfl
	HxXcONltxg2T024u47J8OxiclUqZjRFxYvdneodKXccuDVlAaETjsmZSCOHFSzgLV2jon0v5qkb
	zG6+xhbQ==
X-Received: by 2002:a05:6820:4b04:b0:71a:ef00:9bca with SMTP id
 006d021491bc7-71c1afa2154mr104053eaf.14.1796664182552; Mon, 07 Dec 2026
 09:23:02 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115153.2995616-1-lee@kernel.org> <20261207115153.2995616-11-lee@kernel.org>
In-Reply-To: <20261207115153.2995616-11-lee@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 12:22:51 -0500
X-Gm-Features: Aa3M54pmkU4TqeFWlRRQVR7udJRWmC7IlwVenG-rWi31KZuli1LN7BTWMJvVa0o
Message-ID: <CAHYDg1RCv6zVs6QsDOUT3+vCZaf_ZV7vr-ntufyVi_b3=FKt-A@mail.gmail.com>
Subject: Re: [PATCH 10/10] RDMA/irdma: Do not set affinity hint when
 request_irq() fails
To: Lee Jones <lee@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Mustafa Ismail <mustafa.ismail@intel.com>, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
