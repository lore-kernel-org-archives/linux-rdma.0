Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350856;
	b=Z+UFt7848Ne5vT+7sftV0zVGVIV3AcC3aXO+AQetUgCL68NOYmYqRKciOpII7Vi2HId8
	 3u2w8f/Ua452fm8PcqqwVkONhN5Mtm6/1XxWlWLedruv8mTNDF3GRk0pqFC8kogg7utPv
	 lUsSktwYcrEGlPSaTM3z/ryA7dTQf5NDyEoXEaSe267MDiE7MER+q0zKsb88aRQ9oJSfQ
	 S8q/xCSfPVA12RkkjHIY7cY958yrasGot6cSLyrP0wuDGxFTQNRraPuffvZ0zXdMolAOu
	 1n7u0Aoll0CehXIiVomVpH3h78/Y4W1tK1szbDanORc5JhMMndriivrbJ8jZDwF0eMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
	b=DN3BR8AhowpOCZhdYxkNa2b9kp5lXYe+gdYBA2IC+t22sK+fwcC6fYazaxHByHM/7YTA
	 Qq4tLRHv69hWM0KHfO7eTGmGrEVgAhPVVARYmIdfnsWIqHEJ3exC7HxkJt3/hDquIbA7S
	 /XL6AUij296icT9M+mTMzYbyPIV5zKFdZ5F/HKluNUjFzAYCp0iOPKRgj9H+vdFhXJMQp
	 sEhMzj14HQdaxW5goN809jBs4RQNZ9+amqtC5P63ljezwCod2vMZBy0ZMItSmzaT5jEMU
	 BCKyHADQD6H7QGgyR+fPhVmQRK1VY+JFUt9ZlPOXd0zjRv8y/KTkFyBlvqVz9huMvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMnBMbev;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F92606A338
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 02:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F92606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMnBMbev
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso194666a12.1
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 18:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350855; x=1796955655; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
        b=GMnBMbevdKi4P8vrwScLz0hvjmcUSR1kE1UCHgSQYxdIMmraHnXNID3lcx+o3rz/RI
         dJghQvceTMTY8ea58idGuQnEJZbL61yMQmQceAKGa82RjyyPhFhXglHK5xk3o8fMPmL1
         Fz8WJHbQPMryJ52JpLMimBAzLNpXsnkUw7AoLbMgE7yBX3fIguC7YqCnVCC4JGKom8Y0
         rK/dktTYFV9n/6tQ4paDHTJWyDrJ+yUZKcl9/SLKceBn/Jaq1Edwk+CTkgtsPx8TjiV0
         YMxHfTFWPNahbYxrRslAdJN12GYlpYE18Xx3ajyWb6PuQlt1w1ursnZSA0SOtNRZtj1j
         H1ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350855; x=1796955655;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ny75eUgLp4niMiD+s/c/habOYMMwppQ8MqpRitLiKrM=;
        b=mgkSGGv/YqAY+iLCpHXx6TPjYWQ8pczvtzfgTu6PB1iw/hTzflxEf57ErizfaNJcRv
         RNMlsxxRniPJUld/7OUk/+KUxomdHvFJ8VPOrG2jqW123/IsgXIZPKvJB9Aw9UU8TWAK
         k3eQsi4qd+1kwjIA3Qmr1otgBBB+TKINvdrjY6imjzv9gdelYczAOMpzLBcYpDl55UuQ
         +Y/MBqEgpMAInAXPaIZef1QJz6PyMO+OtTzdYuu2FUoD0PY7xsEo4ycxii41HZry037l
         yWjuu1AU8PUSofiIuiWYO/TGVDsqSOxavMUppeqwGXDYOi3k/aNVJrT9xCIHF3N/uxXN
         PjBA==
X-Forwarded-Encrypted: i=1; AL+hErHlgNSHi8kiOvnRTQPprdEY5765QeOq6cus557sWbaZsJ9F4BHtW8dN+oMFCWEv+GYzuDEFcCyV9/vl@vger.kernel.org
X-Gm-Message-State: APuU4Z+oh6O6f9MRXumEyYNv0nCknEtTVwY/T54bCl0ZVeRmwAeSGhXu
	cKNdM46dYcr/wwF8YucQFnChdZwYGP5n8GHrDZgQZ3TNqjsbrD90DUMI
X-Gm-Gg: AZFdTZeMCKJ9BZfVduZCa3xKPO3j+05wP+qQn/tHprpXg519BI8GGpUe6b9O3RhmVzs
	QaIZSVXyiS50jQfA1xrBUeH81TUgHtIz0Ex5lCCvmvfXpSSIEMsX0hxZIpT0EghHZ1LHfNROJq2
	ciFQyeGPoD2uHrLfUOdy3ofD8FnOuJvKJnQyCPWypnyt9P7c8UI/dBJwXQltDSvH82GyCrdRJm2
	/e8wix2769NwsOgnbiq2GLjY8QFT8Ikhpd8LT5IiM97u2oZ8D2Ee19/LSBZuu5mCXqVRMZfk3gz
	Fji386OEbEeIMEoN+ottUH4JUgSO5ITUgHJPy59B8k+cGxWAdjpkZBZjy6I1V+1tzqWc0rNhTXE
	qXUkYiCdciERLZluSDLCZiAM6HQzLHGCHkoXanG5pE8V34vvi5fp4Zi9wtdW8e8vxhP5mw4OpLs
	+hWl51iVY6nbfZk1IVqBU7i/GKN4wBt9uKAZU/AsgfhET1bavFpKgRhSrQDRt6kzOfw3xbzsDfg
	PkV4ostVZSO+mXAIWCct425UR9WCSfGIhVC/+e+ZZ9iS8rlD9uJOs/AIdV5pRsZg9SDAjwG9CuC
	zdY+V66kS6r98ewLLNz66Ul11NmsZKBjkMWovAw3phK7pJtkdbiPNwDpbaa2KaBl4XQm3wJfCpU
	vSG5QIjryMD/yUlU=
X-Received: by 2002:a05:6a21:9182:b0:3e2:8e5b:2a8a with SMTP id adf61e73a8af0-41561939c27mr642229637.31.1796350855299;
        Thu, 03 Dec 2026 18:20:55 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237dd9c1sm375442a12.22.2026.12.03.18.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:20:54 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: mjambigi@linux.ibm.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v3] net/smc: serialize clcsock release against CDC
 receive path
Date: Fri, 04 Dec 2026 10:20:46 +0800
Message-ID: <179635084661.26810.15769092303917006209@gmail.com>
In-Reply-To: <1bd7af43-7043-4263-9d2f-15c6d6318c9e@linux.ibm.com>
References: <179610581608.84222.8603821461741221796@gmail.com>
 <1bd7af43-7043-4263-9d2f-15c6d6318c9e@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Mahanta,

Thanks for the detailed review.

You are right on both counts. I verified that 46c28dbd4c23 introduced
the clcsock->sk->sk_shutdown write into the tasklet-context receive
path, while b38d732477e4 predates both halves of the race.

I have sent v4 with both issues addressed:

1. The Fixes: tag now points at 46c28dbd4c23.

2. The patch now closes the class rather than only the CDC site:
   smc_tx_is_corked() guards on conn->freed (and a NULL clcsock check)
   before dereferencing. Since both the writer in smc_conn_free() and
   this reader run under lock_sock(), the access is race-free; a dying
   connection is reported as corked so that no further RDMA writes are
   triggered while teardown is in progress.

I will also review your clcsock lifetime series; as you say it is
net-next hardening and complementary to this targeted stable fix.

Thanks,
Qican Ma
