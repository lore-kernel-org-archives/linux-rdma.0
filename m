Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699493;
	b=n/ha9/IjBWpmTRPEPu2T7bF4gNEhkPYg2f1WTPZL7NNvbArF9NbhcW57nwy0DYqNxy8a
	 gF+hQuEhKUh7DrGmRHw1SDMbBdScT/lEDhWATmKk+WWG34c9ApJjZC49NLyODaCuIKXnC
	 XRWpBQg114YocdvxWnKG3yaUAlvjJ49+fIEK6tVo8T8a4wKQl3J8M1Kpra9SJ/f46I6lc
	 x7VZ2YwbC3TG78lA01KXu+xoe3kFuJLKph+kWJfRkTR4E8CDrSMsVk3+a+O6uaCIdi4kj
	 BvxJfBrPAdWXNcE2Q46hODg5zFq1Qi9l3IMLZjtXJHItIAAe1jVQHpjXD2u2YgV2qNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FlrZNrQIy2mJQ+lYxpcdpac8VZ5chaI6AVSLr8y631Q=;
	b=kM0V41VBFCm6xj3xMwOKsOlkFPBTkmSYv8BnrqJno2uuDjUojuXazACNqebumDvRoTGn
	 Ezv+vXIoDKu/LRDHcvM8XCz2tJOZ1z9irMbQmrtMdE28EsEZK7MIk0WGI+hWiRMJVrYvT
	 xd1qbP1vZk6Io+tImnabng54j3+KZg9WA208eYJa9zicAt0REL/ZnZzh6d7wY2fb5mrN5
	 YJVGjnBVoIGP2TA+sDKM+OHCzSirWD47foRObn1rl+IWNoXLWmG1DsdLX6RUnnprca5Dj
	 ZHRBTRQ1A9TH1bs8MQgblR0srgks0QgY2KOdEFAVI6zqjHd006ohOn+gJwCisEFXNSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHCUddXN;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB4C606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 03:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHCUddXN
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so654205a12.1
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 19:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796699492; x=1797304292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlrZNrQIy2mJQ+lYxpcdpac8VZ5chaI6AVSLr8y631Q=;
        b=VHCUddXNHITUiVhuGuUD5tcI4f2hd+p+8hGAD0YR2wsdOXFSygLeXFwzrncKtdwlQc
         dQBRaHuqgoDgIXNcb6MVeuCaF9grjOJuSMRu0/cqJIAYlHdXT2Lezjv3Ig2Z9BbFNJVp
         oxqcZ4ZGA3YYpv6oOT9bns/mhxae1WDj+QdoVp/TN/6NlA0CWQ8txWZ7Nw+km27vMopX
         7UWRQ825jGUWzCeWyxCVsKlhyxjVbtzsA+66C/QmT8+dqshuEVdOSjmys52GYpQP4sAE
         9cBv6qDk+J8ldyL+BInuu6X5YwnqFbzYR0XRsEQrtZpZ+OkRK8EY3ABCEVGJEUnnjZF0
         mC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699492; x=1797304292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlrZNrQIy2mJQ+lYxpcdpac8VZ5chaI6AVSLr8y631Q=;
        b=g+fn8EiOYMZty8mflzja2/f0sGP5SgVm83GRI94RrkfLoaG09MqlRtrsBSp0ip2ugI
         Sw1nRVZ8awvtP8ZivEMa2hwKe1fWoU1j20a6qR0cC0wk58ESj65heb5xc3Z6kilSXdpO
         9YZovuCsUM6F/Xa9GPGho/4ydfAR8Psklj4Gzpfw6M2MHR4ibQAMIiFJvwf/3Mo/tPWb
         iDIRE6ZOrJ3Hq1Qfx/YXlM/UHL6Hi9uT3WPvxQxt5n4Y2B3/YlZ6VHB7Kb1h2G3t6YxO
         huFEwPd6tSRPqzSfBDZ3p4kZ8SCiTHi3qtSqGGYynnX2uSlekjhHw0edSrDV+a8rBQ/O
         vf4Q==
X-Forwarded-Encrypted: i=1; AL+hErEdHc6KlSeCJBalX/0cQwKD08eIOHlRF5gihyc3E+X4Qm3t0R1lcbceC4ciElMXa03b9TbFdxLMrFLt@vger.kernel.org
X-Gm-Message-State: APuU4Z9JrQ58baVYIrNS4unVBHzAGpPfXFao0VFf7k7Kh//UzKdqMYEz
	jJbdflKFzhl17OQxCqHYR2JV5UcN+DCazZzHWciNRBEgCxs878so3u/2
X-Gm-Gg: AZFdTZcjrcWl/ZcfeJLvbHxAikKq5NxnNdFOnRK1CkazzISqXDOzDR3N6lO+/llZaKc
	VQS3WgMc5cCFhucyduJEU0CCJUqYAF0czjNDkj14wdIK8BEOBgPhBL3xK4vfn83gcUOdzstzWe+
	ZhWb8tbJ8UCRNUhXNOmQv2djh0sj+V7ca0NZCincI+0xed4LzKhNLTAEcQxLlbBJsrhXEyKkKbU
	xGpE/D+XYQW1dlZfzcHiIskoFzeBceMEGJhhvQwUeHmj4H00R6thnfYU9Yd7zuXmHRzeYWCD9vD
	0mKjojP5pL1E7z9wpeDPXk5MWOzsBauyhKYgi+7GgvH74oxIA0zgP0HlObl+jq+KTzbmvY1xAbI
	yUfM+5Ten/tzhLcKPci0Su7WNQeOIYwUuP7+A9XBsd2mUa7ihZKHtphlNMJWNwnhtV1dbFzkTpp
	WLyUC5g+8z4oHLJPOHk9yvkrQc2qBkJH3OsWuNlYGB3yk6YT8KY1FE4i+S51KpG7vVd77a76qe3
	sdAf4n9uX2jzFze8n4TBBpcmr184zNfSTHcMJI5emxlC1VKRhJasK4NmIUNcM7HRYgwKcDBapoK
	csQt05o4sEy6gZRVvyk7mwlZ0eY8IHDEbNonjIQI
X-Received: by 2002:a05:6a20:d52b:b0:40a:59d5:2584 with SMTP id adf61e73a8af0-415619381efmr12800294637.26.1796699492154;
        Mon, 07 Dec 2026 19:11:32 -0800 (PST)
Received: from dell ([2407:cdc0:8008:1d67:b640:370c:f07f:d56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce13adac369sm3400253a12.9.2026.12.07.19.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:11:31 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacob Moroni <jmoroni@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/irdma: clear push_wqe_mmap_entry on error in irdma_setup_push_mmap_entries()
Date: Tue,  8 Dec 2026 11:11:28 +0800
Message-ID: <20261208031128.4138833-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHYDg1T3YvhziRsx+O4R3ssrocU6XamhZoYgJ7TP+m2P3HYvTw@mail.gmail.com>
References: <20261205145247.1712139-1-0xbeac@gmail.com> <CAHYDg1T3YvhziRsx+O4R3ssrocU6XamhZoYgJ7TP+m2P3HYvTw@mail.gmail.com>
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

Hi Jake,

Good catch, agreed on dropping Cc: stable.

Tatyana, should I resend this for rdma-next without Cc: stable, or is
the push mode code going to be removed?

Thanks,
Yuansheng
