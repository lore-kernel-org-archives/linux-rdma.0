Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694937;
	b=eC2twgA75VRcrUCajPtdOeN4oFOI1U5vrY4XVHaCLVvjEywCtq5828/a5V26mJa7jALL
	 X5puFF0eHyxv2PLZpugAVDDE4wNMCl/zE5yoBnbVOI3IPiXrArzNcrUE4Uo8bkPQPY+F1
	 dNNzL6qVOPXYpmLio7K/V2FN3cpiBEkcR889q2+utP9EH6LJNm7MZsrBO2PpLSkoxbRsk
	 DfZae2IDg+7X9ZDGQYZRGmHW01w4Z1YcWN6F1k/IpIQwPxIwhgdIWV9MjkRP5E6K00tJE
	 yuZa5JETgbuq5P1dEF5E7AlPIT1FReXfxBOIIZmYcRAPHY0uGKF1jNZHai/BNmWxSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
	b=g7SfoAXjeqBqN3snjo15sW7P/gZWXdMe/neporXdedXmPCo3RaR9T1cO79Ui8t5Xw8V3
	 RvOr6b35+Pj0Cnzv1KWLBxOpzegmd0WhkAHK0LyoVVufPQGr5f+NUsu5Lp8sRZS2wpxrd
	 z1v1PRYIhfcs45i/PKGqlLi+DPbBmUWgPEg/vCxx21kfN5ycp/84J30Fg7ZleKVzkWsQl
	 xREyLGkyAa+6lFZhvl6r13Qh5lgAnJfWi0jGBuPAUel7Im7U6SyqlssvpZ9KcA7e3YEWx
	 E3Fwz6RKVM9gEg6bQDr/f9hs31ZKOdKvExBdo/umFYWhPbCI9EI/YLUu2flGAA6UGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXEFIiRm;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913D2606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 01:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXEFIiRm
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2705838a91.3
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 17:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796694937; x=1797299737; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
        b=qXEFIiRmOJ/GFTok2YdoFmaNAxZBXYiIAFVlxXUuPj+85Rb/RpkszPaulIe8o1CKNf
         1CoWEg9kh1gK36/sCkQ4OKxMM1nEyPpFSYygDx8LEu0zKTugUry3Ouaz5kgNiqZhz2rS
         bMYSOhkVEty67TRqjeW/QI9H8+LdSWp3TSIiZ9rilOTlQnjiQwsfFH5Y4RkNoTgsMhPf
         IMVlMP4IEUiA11nRjSkcaGPJN5Etoiz+YWHcff2Buk/4Nx0f/FXKLYvVebCe21Qsz6WM
         5t4G6r94CVRU+wxCXBQ7upljQTLZjyeWEJUQyIHHwzUQRLqe8MXm4ZaNatEAUA3Rq8c8
         Xj+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694937; x=1797299737;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
        b=cdDQbMn35hIq0+YtAB/9WpY+sG8MlSWZN9ZgGyJt1E1osyUvA/86vZwJH6AEFlpHK9
         NA7oDcj+BjGVx2vgdRkWDgjGTvexJGjRLM3b0l38nFpzpZDU4XV3J2Z5HVeS1hB6H4o0
         v1tUM+0LbSOzItpIElLyKdYoKZE4CS6IsB9DpQXJdUyORDiy5RF2B+FQ0nikQb0IStf0
         k7ltETLVUl6kZvKoWU4lC4dtHdj9Fz8p2uVGN8kSa3EDdRvp3i5NKwuvkDEa9eJoHatL
         liIu1lQoBPcQ9xqmQ+RCKdRFoMr6YLHu7n7LBNatUCtEeiZT8Lr9jicNoYsVOXlVRT/N
         EWEw==
X-Forwarded-Encrypted: i=1; AL+hErH4DOxD8LPWW6BgqVlbRYCEj9BffM7QbdS+fJyWfvU4zSOUeHvWB3EZtvVYUohzCcReGlrFkJq3p0SQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEnuDjzuyR8kxZnXTMXaxiUbNcuJPVrVeV2Mku3e5VOb578K2u4
	nO8dtumwKREiYmUlEgVK1scKMDp9Fd0iZNNsdtnOc55LUjIsOJRF4Fj/
X-Gm-Gg: AZFdTZdPrXB2hnkq7FIGI/U+3LCmo8VPYcrTdG+GpZbeRiPtR3GxGG3LtM/myA1WTIH
	HYJB6AWP5YJ3oIXqC2W3Y2uTBomReaj9Crr1LWrr83HOb0COCBlz+Jqp668l+YJZQbFp+4maKTl
	SKPd6Fwtc1ijDojeIs3tkshIBwFvvp+tmyXWz0pLoVWp67bN9/eV22SpVtSvxyDlfnOHYW9xe9A
	ywiKCXkJbeWr250SCpac1X9Kngl2iZ/ylNTzT4f3QgIzV2EO/o0cQDZRzGVwnNy94371gnRWvhe
	i6SPih9RluMs+C7zyfTlSRCkOvHmh1RaSYf0nJzW4opd04HFqk0rOuqv+gO6X0JSBytTGBHm7Q3
	fWnGL2ciyTElDLeFcRhUkvxLAuoKHT15FQLFPuRZwsaZiPnVxzOiR+Lc9lkhULNMI0ekqWIncJp
	DyOweiWedP+9lOz6YHrW8fMU0cl5MwmL7T7WNILHLHBvVyWnDG9qlyt7uclJJYQm7R6UsUhwuBI
	svx4YMdaDPs0quzKY533jCBm4W9Dx00GmY/bGh3oM6eaCvlKWHE/348nTc//WhnoU4k4Z2Q4I3G
	/s1RqpSryq9vSZL8qpTMXQJLTgBdmWy6JZzi1YwH+Cab
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr10017866a91.14.1796694936804;
        Mon, 07 Dec 2026 17:55:36 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm1573387a91.6.2026.12.07.17.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:55:36 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: sashiko-bot@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
Date: Tue, 08 Dec 2026 09:55:27 +0800
Message-ID: <179669492767.12253.11078795235027202189@gmail.com>
In-Reply-To: <sashiko-outbox-254375@kernel.org>
References: <179657019280.87140.86612621177254460@gmail.com>
 <sashiko-outbox-254375@kernel.org>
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

Hi,

Correct, and thank you - this was a v5 regression. abort_work is
initialized only in smc_conn_create(), so closing a socket that never
connected (socket(AF_SMC, ...) + close(), which reaches SMC_CLOSED with
use_fallback false) would run cancel_work_sync() on a zeroed
work_struct and hit WARN_ON(!work->func).

I have sent v6 moving the initialization to smc_sk_init() alongside
conn.tx_work and the other per-socket work items, so the work is always
initialized regardless of whether a connection is ever created. This
also matches the file's existing convention. conn_create() no longer
re-initializes it; the work cannot be pending before a connection
exists, so the move is behavior-preserving for connected sockets.

pw-bot: cr
