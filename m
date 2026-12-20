Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766378;
	b=BvGKEcLf6orVIQ91dh4XMGTcQndWMJVoXDGw5aqREUQJlhSIbyG+C7Ynh6NjYlxLqBGf
	 BrZUgm/yrYIbLMKXb6MUkayPg/OUh7Z2l3seq2OMLikj/6zKaALq62Lb7CIXlunshsrCN
	 WFRhe4h3mMuPmaXmX/BegULYGldqSBxJ4ybTEuAmSwZxJRLZU+bQ2RMWnAtIaBbG+yHDQ
	 CQPXDNzAEetLG5VMghTn0QG3tJMmYJd8GB1WM8vJ6xdjHTLwV2Fzc96Bdo8udeufPeTKJ
	 XYzJuN/i1/cbwU1qwOKaO86WhEd5PDPAjtiNUoS1XvJ+xpUtiQQaOrX6oMBBHijm9fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766378;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ZGdlPsojv77/9oIropkmh17HJuXoUcFaeWmK0ftX1Sk=;
	b=lahFhVyjDgapD987rH77CdrVtxVetDtw22SEw6oeCHtGZe6k7fh6CeRECvn/KsM7ON2I
	 I123Yrb4KdFhbhPUMCKFfHVrN4xLlIByREo0orN1opZKUrxKHpfotQ29zEvXaSDwQ1G/Y
	 iK1ERYZGpJGGt62ImiwTeW6ilMXkOBkSZTy2sZM/pxxEzHVlcmRT9OhpXIg/QEGFI9cdP
	 h0As+ybZ6nmaeYxH6fZmR1itEq/50uWgcSQ+Bh2dpmHvbpKrtVS2jyslRg1UByjBAWITJ
	 jSsXrfpnZVHBHzlMJYTSVNiyx6k+YNx0o/MBkwgCtuDYgIeQB/DyJZRoNzTXe11OG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/yTpSQN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F10606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/yTpSQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D2F31F000D9;
	Sun, 20 Dec 2026 11:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766378;
	bh=ZGdlPsojv77/9oIropkmh17HJuXoUcFaeWmK0ftX1Sk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=T/yTpSQNkvDgMQkyZKvi24iXtKe1jU3SRfNb3wY0pJQfrHe8WhhK77AcrkC9CMI+W
	 8bRfau2jlanbLml09HJktoESB5qeTRj5p8kx6wH2r8IGVdkS64mZOklzsiY3dgXbUl
	 tE6mgXTyOeXzyM3LkFduKBRtBllyYm94SPrSDNB8GYct+c1pZUPWNxrH7tDki4bVcM
	 r2BvM2dH3P63r3+eNuP0tEJj+scsCMGJgNzFCbpZEc7zafvQ+/+lUXlN9KeVZsQ/+k
	 2/xvOtIloM6LJ6sw+VF2JQdFOSHw0jcz3g0rdoejnqCnz4To1Iog13G49irsX1A7Ek
	 MSWeD9rz6IISA==
From: Leon Romanovsky <leon@kernel.org>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, 
 Jacob Moroni <jmoroni@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Sasha Levin <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217130429.2741904-1-sashal@kernel.org>
References: <20261217130429.2741904-1-sashal@kernel.org>
Subject: Re: [PATCH] RDMA/irdma: Fix ABBA deadlock between qos_mutex and
 ws_mutex on TC change
Message-Id: <179776637379.52594.15985658568461828515.b4-ty@b4>
Date: Sun, 20 Dec 2026 13:32:53 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Thu, 17 Dec 2026 08:04:29 -0500, Sasha Levin wrote:
> On E810 (GEN_2), a DCB traffic class change can deadlock against a QP
> being destroyed, or against a RoCE QP whose address vector is being
> set, when both involve the same user priority.
> 
> After the TC change, irdma_sc_suspend_resume_qps() walks the QP list of
> each user priority with that priority's qos_mutex held and calls
> irdma_ws_add() for every QP, which takes dev->ws_mutex.
> irdma_ws_remove(), called from irdma_free_qp_rsrc() and from
> irdma_modify_qp_roce(), takes ws_mutex and then the same qos_mutex in
> irdma_tc_in_use(). A destroy that takes ws_mutex while the resume walk
> holds qos_mutex blocks on qos_mutex, and the walk's next irdma_ws_add()
> blocks on ws_mutex. The QP destroy hangs, and so does the TC change
> event, which ice delivers with RTNL held, plus its tc_mutex when the
> change comes through dcbnl, so network configuration on the host stops
> as well.
> 
> [...]

Applied, thanks!

[1/1] RDMA/irdma: Fix ABBA deadlock between qos_mutex and ws_mutex on TC change
      https://git.kernel.org/rdma/rdma/c/5e7c48aa9a12ce

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

