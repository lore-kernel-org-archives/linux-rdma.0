Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637717;
	b=kI22e95QGTeQyiWarb/JpyHoJXEkqRJoVchxBlwXkLKS6S7Gdat1q1EbWBwDErXv55Hw
	 fns/N+7j5f2dR3/6O15R9/82OPRc9AJNR13O9zNN0q2LzPTMNHgo5u85xNZPNvmQSTwrO
	 bkuHWYpLo0BUDzQiYQIEt22WDQfZt5LqtWezwpNZvESYrdnzmiAPTWuILqpooIAaJut7c
	 KayInlpTy86EgqorPNG0LyOghXv8CNTbV8d6c9Q0LSMQFB/41MTBSFghvfOnT7PT2YqNt
	 foG2oTSDYZCi2wg7XMz3RPqn29pjNnBFqBDQ4V+mFjzVQYPJEr0PFyFdSvdN9hfpT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g57f9/MqK35k58xlmYndpt2IrqVVKU+fIEeSuTc6k6I=;
	b=zHLU+P5IZKIjbvXTuW5RZ6BzUkUBumQS6/j65LBRq2FMwvlppAVJzAYw8EqMLwmP3rqP
	 H7itUZjkla7AT8tXvH2142XTDyQkkMW3h/Hh14MVImzpjMKBTgCXzQP6q4fWnZ/oJCQ+D
	 f6Qk2YZYKtDBi1+zI+/KJeecZjFLPePb862aUINpkpEazj8jKS/N+paDChDxOWp2BMWr9
	 DmoI9XgF9RqDPmEJ0plEL8poUXEGIjx+sDbbpjXP3JtKDAqWrBP/ozWdnAbrFLNypw9kN
	 ryW+/6KA6GzMVvWt58W4zlkACdbFPRZmbparQjNUFfRqtw57JVXgP2uc1EW3VpAXidQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hhwzidh+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B002B606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hhwzidh+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7D51F000D9;
	Fri, 18 Dec 2026 23:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637717;
	bh=g57f9/MqK35k58xlmYndpt2IrqVVKU+fIEeSuTc6k6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hhwzidh+eZiSjhznvoj9aq8sLlFywbBt1smq2E1uyoV9A98w0OgzXIFvlTSDN7BSV
	 BLI3nbk5MllhmPHMbUnEs+7KbCT1cMQpi87HH+YI6EwJBoow0RLz6xz0IoQFhq3LW2
	 0O9J9ONCS1RY1lJr/hXesYwqv/izQfHL56qr+HNKaAA9F9NkALfiqDnE42iB3ydm+L
	 KZ3w0AX6gp75GwXrqtgaureGOF/2ifc+YANChKoKxPDKSxnn7/k/7r6sIgSgWDqJK+
	 phzwx42uQvIMn/2MZk6fHod2s1TXyVmMUztnKf0aZTeKBGQsXTyej5S5vziCrA3ecQ
	 nseZ7a/h/DcYw==
Message-ID: <sashiko-outbox-278840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 00/12] psp: socket-less associations and
 tunnel mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:48:36 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 7, 11, and 12: no issues found.
- Patch 2 ("psp: add support for socket-less psp associations"): 2
  potential issues (2 Low)
- Patch 3 ("psp: add a psp tunnel device"): 3 potential issues (2
  Medium, 1 Low)
- Patch 4 ("net/sched: add act_psp for psp tunnel mode"): 1 potential
  issue (1 Low)
- Patch 5 ("net/sched: flower: add psp_spi, psp_ver, and psp_dev..."): 1
  potential issue (1 Medium)
- Patch 6 ("net/sched: limit PSP offload to opted-in drivers"): 2
  potential issues (1 Medium, 1 Low)
- Patch 8 ("net/sched: act_psp: add hardware offload"): 1 potential
  issue (1 Medium)
- Patch 9 ("net/sched: act_psp: report hardware stats"): 1 potential
  issue (1 Low)
- Patch 10 ("selftests: tc-testing: add tests for the psp action"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-6 and
8-10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com
