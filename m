Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878356;
	b=ZOS4Kj9LDCLrYE55ATQUNe1eCHXQpnbenTAgpVUjs76Y5CkmJNHj2AOyuHdGLVqqAEA9
	 7TsSWrYmV6+YO8moapE+Ybz9Dz7LPAPoVNRReUYmZcBLnOdQbBGUTur8GAXoSKL+8cCda
	 ecyRcobIjYKJfAoX3BEVcJyqNrPkEoAI5zDrCe/jN8oX+eghustAPpFHRQ+CkVZJlbLrj
	 cUUBegjdSRczSshqyR2a+ClzqxGNwjKbIUOyP1O9GW1zItlgcad6XJx94JXHHLs3i4t81
	 69/NtNEZsnVXGdOmIdiAMb3/Jd56WBb8BDJ+aBcNfxRy4sxDCKR9jSozffKyZ+LzbCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=niw6fErXPV+mDc6etsrs2VQ0K+fDZIiGiEXjzHWWk1k=;
	b=3ZzaNPvLoNchq+LBPV8ILVenU5ZjmKW/NAtktC11bEn2qsdq9gdP3nLJd7Af4+8DlZOW
	 SHq1x3/vPPG8kPK27n52uUy+xnXdk9XcIU8vzytXEuz/+XKmirsbdVCLBCw/T7NATQUpo
	 gWI4rqsKZyWDpfMVV4knYkRFTo9UVhJug3FmBl47ja2HXFZlHKgUqyRVCWi7hCCwO6lkX
	 2Q/4WvJDoYnJh3yVhWN55GuIUVxhLL8YLfexmPYFGx5eT3F9lksDQK6RQWLHiKrCMH2mT
	 Fa/ufVX3a7d7r54d75DQnbCigUl0oxaFd8GXgeSeD4OZZdBIkdke6P0d6F3I1hGbb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PshuEcPc;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE1D606B9AA
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 18:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE1D606B9AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PshuEcPc
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55f19d45cf4so323111cf.0
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 10:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797878355; x=1798483155; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=niw6fErXPV+mDc6etsrs2VQ0K+fDZIiGiEXjzHWWk1k=;
        b=PshuEcPcRB+vZgGxhC4RbObiYYbYd5pm7niFoBTzslD+zitGk0VU3Jd2u0wn57fkwG
         SMdXpvgxrizQHRj8OeWFyrFrKN9vgvuJT4+SnEMsX+bzLvHiMkApTvtCq1jeYpKYOnEU
         boPRp1XeHN56iZtfIA02C7UlPjchbwvR6y7DhLqalXIq52t96hjQHhieZolR2Awdj6Iu
         d3t0h4MHa0oFg5R2YwgTgyIdmX84mv/RA2ID+Kxjm32WhfARKieACduV+7D8tbk6C9IS
         sWKv3uHoWFXdvZDwcB6NCHc8Ii5fMFnMkvlYM7IQq5GnVpL5TwNh/8nEGENzJhWd0usT
         h/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878355; x=1798483155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=niw6fErXPV+mDc6etsrs2VQ0K+fDZIiGiEXjzHWWk1k=;
        b=MyVhhYSCeYg6DZqITfDCXucmhd+vFUQmg5XKVD1jL7Cas31p1cH2zN8Pm3+cyD1xVv
         XCc6h0L33AIPRXZjMV0CfAUb1Kjj75L+x5FMItneAbehDWOoHEHAyrE0M39T0hhfNGB1
         pCf5uoUBA/YGHaZHEuGiyUFGaOmGApGQCZ2TSJn6VndT3mBGgSycnUw8Vx5WbqPiM5Ph
         NRjqp59FIMEl200/bHuKkvJSo8GNxMZBgFGPSxpAknAIEUw8DWMQlLHlc0gZWdrp2XOt
         1mM73k+40BKHTuDEXsGayqrVbcGz7dDz9SoqE64rBZWEigAWQEQ5zkhm+AnNAoRN0oj+
         eFnw==
X-Forwarded-Encrypted: i=1; AL+hErEqHiOrMZwVoA8aj27zRvMhJKzBMRt+ci1ICf4/kP7/gbVIqjzsv44jaBnoM+cm4AV7LDQFl2qYKIbB@vger.kernel.org
X-Gm-Message-State: AB4q+uHUmVGB34/WKq9KOlCi1qiOmcqOcZ8J/nLq1gcd20uWpBR7hI/n
	FDrClvjVmjMz3W5kpAfYWO4FhkM1RgFO/8IlpSA28hWI1ZDg/6eJRvs7DDJxF7A/r+E=
X-Gm-Gg: AZFdTZc0g6tqaM+4xRa3kRYT6QVPJ5xbqkjpMklujrUOzU3vUFwWhwNPL3uKGC6k/3k
	KMqnF1f1xLzuMfh96qdhs0VncBOeqs5EwDtgdevFAahxYaslIybpl1kEp/TZCQTI83ezCXWScaY
	FINo38ZktX1FZZaEOiApSp5hFevMirrO4eFX/EwUCioUzxScTJCoXAU5l5XrOS215+jyV3IQ4he
	roLTIkq62v4tp+Kes+3p2jBypx43NXhdEjPViS5LcxUQpQBW6dEQuLljNGirMtu3kGEe/QFJbU/
	6SZFBCJneWYRY1nAJiel/WhR2Uk5ycgUMqmubCN8bmfJqNtwijtX1N0TMk6bLQKT+Z9WR4JXeqh
	jT2y469elerwavwBvk4yff1g8N6pcfFwot1K++dXmC15AuCYniEJlGRTem1DVAjRTYPLvi3SJ7H
	vNu2OVyNDqgN/1L1Szx5QcQpUiLU/dy3mrYcfD68RUwUGzax9LghscdCv00nhTXFTlr2n6EyFBx
	RtDukb9Sh8NaKivjlVxn3ayvvw0E1y4xsrOw2AdnfBzvQO2nh5E6z0gRJ2UyJT8dSos3/MTA9Bn
	HxiOj4gC8Sw55QONURLkwyWjgEMMr6S463qxlMmzaf6ZFGwm2DTFBlqlbchn3sM4lalv1EPoGQS
	3avkilnrQSQwi7XhxcrPAKE6DUCHsLW0=
X-Received: by 2002:ac8:5f4d:0:b0:55e:ada2:c89d with SMTP id d75a77b69052e-5606a506b23mr146215881cf.12.1797878354622;
        Mon, 21 Dec 2026 10:39:14 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm60047246d6.5.2026.12.21.10.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfiHx-000000014PH-2Ief;
	Mon, 21 Dec 2026 14:39:13 -0400
Date: Mon, 21 Dec 2026 14:39:13 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Boyer <andrew.boyer@amd.com>,
	"open list:AMD PENSANDO RDMA DRIVER" <linux-rdma@vger.kernel.org>
Subject: Re: [PATCH net,v3] RDMA/ionic: sync the page table for the device
 after filling it
Message-ID: <20261221183913.GE134039@ziepe.ca>
References: <20261216103529.208499-2-fourier.thomas@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216103529.208499-2-fourier.thomas@gmail.com>

 Re: [PATCH net,v3] RDMA/ionic: sync the page table for the device after filling it
           ^^^^

Please don't use the net tag on patches RDMA is supposed to pick up,
you are going to get stuff lost like this.

Jason
