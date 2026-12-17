Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797536580;
	b=ch4BEUf4TG98eL0uS78sUFoVKVo6Uo/WGfYI3t/3vB4vE/TIQo2eFb7+8FhmXtcWQk81
	 5407CYE+TyDENvM41F0hn+qk6JxUfa4Q/wmZabIfuJhrjup/zbai9TN48oLWiLMH/M7Uy
	 sZo8ehLGdlp6Q2+mKMLS1DyMOTZgCI2/Oe2u8qRqn9+ZlH++ddV6ur6Y/fBCiv3UDnXMh
	 eJjwiu4MvKxlf64xEtV5bpSbP0wZy9oPxyukJY8PaHYYjC2Am2FkKMSB3qB5XxBy0B/aa
	 Fvq5iIJGhJok0448W4L8BTG0SMY5xyhbj2cQ95ux5hgqy7DuWT9z+M5GKQsfp45Q5Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=T7U4RZJHfnOOzoQj/zzADyq5JZK4+l9vp73y4X36EK2WDwReK6mmhfFW325rpAr+cliG
	 P6X/VMzaDKxNXWzv4FS6GwJoeRirvR5y8qWqCaC0xRauYahaU8DtNu3lF+SKR+Cy/Zxzz
	 SxgZZN+BVTbkYS9Wt36FHn16ObW+oy9DO64FwCdYgya8PYXv9O7YZLr+4MTTfIlr1vgwk
	 BGb9XxHOrGaXhUiAn/g2o0bAmawSKtoN6fwEMJ19L9+vE3A/mxYu2BhA4Lw3TQ1fjvpM9
	 pvKHia4bLrNOjAszPbEWb9YANTDI8315a2zZ8vMiRfKl4121ZqcDd4N2ylYVwziHFEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBRIyky0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BC9606A32F
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BC9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBRIyky0
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so743918eaf.2
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 11:43:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797536579; cv=none;
        d=google.com; s=arc-20260327;
        b=CU07SFNS5+xn7x0btrwifYYl9SK3cJwWGYenDF+VhvlvAdyuepDgG8xxHrwdbiIVNc
         sm59NsOy0RmEeYHxsB1VHTfCcn4TC2ystrp/8N2OLTDQjeAGVrVlkwtwouIuiArUkgfH
         iii6dpHYkvhPa+3I87W3KZ2bIcKyRpbzHbauuYaRwODWjHQV0a8sIytfGLNp/7HSkILk
         b3ILGTWbqsQICWipST4RGbAC9Ylxllh43S/qA+N3tZPd2W8+k3KGhUqMrNi7WtU/6AVc
         N4De2hAvJVASb1wakCzBAbzOcjJcyph0+4P0vNKGJx0hI3feEkC1wEZSZC27wAt4wSBI
         /J0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=UUzxEb8B5orO74xgjAjqvruqiFxblP2iHzEABWG0nMg=;
        b=qT+EMnAYB+1DaGa39Gr4JzGuTCu003MC5PJ/m3VvKCDYJdPYHVLiaArH7JDXUvruZ0
         OLAHQGwZ4EdY8btGNlkxOn+Lh+VORTfRXoye6sgoKVujexBdOwluFKwoZXfQccKW+96o
         jMEv7jWipEt8Dq0K3ESXTZQi4bS2GGltbKBBsSvZH2B4FTSv/MYJvUmgBYie3TNUNyZ1
         5aE8la9xkZsaTyeWf5Y4LQwiGooBXg4T9aHMWBp5z17hNypHmzWhtpuFBgDHV3MMNlPN
         XndIa1B7O/UOtYo7WRFXYrWjQCnKpRnA4thg58xaoTGiPi44d+7vlDd4V2w1MDnA7ZOw
         ixgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536579; x=1798141379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=BBRIyky0BwOKkxlb1j/bGkWE9vBg1Wq84k6TWXg+LJGv3He2O1lv13Sx4lYvK157CQ
         5E/0fLRcAfdgiSUFOc6be6TYVAX5Q/r9G7B8YWEbhCCAGdy19WFXFaqB4MVupdNbzvHy
         1l/HTjzLrEqWrOD+vbe2BQ4a7QMp+y5wr3C0B4Yaqh7X+ETaBGDPXju6+IUqpoI2r9k/
         oqHA/+9OZdFvJL0g5HtoTEEuB/iwp6/29q1GSEYSKX2tbijTq3DCmLWvL5iQfw6KpwlA
         Lw884Iw8UeKyqtp7oRJsqqAvQkRiFXPhne64panow7wy3XTWkDNq2uxI5WiPxaXxONuf
         UawQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536579; x=1798141379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=wSAfoZVYd4MjJAan7DcVF8Ecvr13zamdacCRSv2mDnu/u5GpqmzVmTMvOqfLO19BV8
         0YNjl5Pd6OEGfuM0yZ5Rc/4diI6U1ep+aoX5quxBlcoWmEgO8YhwO54e/mg/+yJnfXNc
         ekYGejvAYKBkU4dSoOK+qXXZtXWj9FSpgwoJxk5P5ADr7hyCk2N6ZO4s64ih3a4rfq3w
         YmNGfu6lvOZX/zBHT63dQ4FWOJbEJMnqi05sZlT9QRfeH9ZP0Anw95P56anLw//jBsRu
         2RegGG8r2twgfVFgjHhnZ72ShNlrax3J7CRZe5D84mBnZ+k87DWvubsXgYObXEooH4wq
         cYTg==
X-Forwarded-Encrypted: i=1; AL+hErEz/CSK5uWDCY8t9JPxwAkFKGah+BxwGkUw7iM+Z5qqIT/i+ldjCXiPIZ7DuCcY/P9S5m2F0tcZJrdM@vger.kernel.org
X-Gm-Message-State: AB4q+uEk0pj2xvU9uvot6kuvogeKsVUvpWEHwzUoLtoUXYKJQPUVHSso
	BjEezXqZjFGQS65yzrEUV2enG0ouwqfGnCgGNBdKGG88jdBQTPI1hswbP915uTL5FQC5QtG8YVp
	AO+EePadv4wCm83f7fYvd3AkpbAB/aIqYF+fyAIyf
X-Gm-Gg: AZFdTZfK7Xto/EBlZ6Xlj8omVFB0XimuPB028HmFbB/MFZuXmpXst8znhUs8rPaZJ4+
	c75DTL03e6YqEOSeYyjQhcFmFgJBUUKx+LhwotpCchNQjH2wi0ujW/57cGVDdzTayM7RkAF5HQd
	0oSPDxvBahu4YXtMsYo9kSUH6xD4iKNyCAPjwkvq4u/CcOtXTB/w+nHvXn+y1xglkrAEgfg6BZu
	vaKS/s6DBeLCKd/lurnvecr2BIWrTrNXYbiTop64QuBITpT0GbTacnaXYankVuiNsljzkY+J7l7
	JgWpLc1nFd3S98GIhfdaWewK4unIcBXgoSFS1c4o2pgi0f4i0ZtNkxaAkZ1bjccZKH530RHWa4r
	W0XTQNdWI5YQ1onI/0Jkgni0LoHGiAh4jYCdM1AS9pC4rvdtUAu1hWniZAtOxhrU0Yj6Vqk1Wt7
	/8gGY31OfLPMil8lIhKuurJ8Cr6ZzuXqIhkRdfoqX9bpCUjMvdVCal
X-Received: by 2002:a05:6820:824:b0:719:1803:3134 with SMTP id
 006d021491bc7-725d55312a0mr2280538eaf.17.1797536578901; Thu, 17 Dec 2026
 11:42:58 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217130429.2741904-1-sashal@kernel.org>
In-Reply-To: <20261217130429.2741904-1-sashal@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Thu, 17 Dec 2026 14:42:47 -0500
X-Gm-Features: Aa3M54pn0ds8hhf571vKn0xLp6lwnYSyEXhMtsJXgiFy3WLbSosK8r_s4wF0_Gs
Message-ID: <CAHYDg1TcaOi-rw_RhUU3PisSfUUyYQJK71SyzPmBY9PdsxSGMw@mail.gmail.com>
Subject: Re: [PATCH] RDMA/irdma: Fix ABBA deadlock between qos_mutex and
 ws_mutex on TC change
To: Sasha Levin <sashal@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
