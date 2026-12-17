Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510731;
	b=DURch6WQMZnBkfjOoBCAlmKfBLXw1n0TqPcJphxDfKkIbR+ZcC6BFWemXdLcYiXEW28r
	 j7aYrPh2quxuXYrBQdPBU3RORBTF7e7yjh+cIRdOu/hzNvra3AiFGzNP5LClj2QQoqJZH
	 3juAuMzkoSfLB3cp83EPQNeLN5UVAwMJmCPwt/Qstpujfi2QOp7vVlihYYGEnzwtz3+Bi
	 ++ELz5/Gt6opM+OfSmO8J48XNjeQOFCKzHaLck6zYn7XnjUej2Q3mnlYZnNBexuxesHiN
	 WfjLBkyLLQ+GfkAhBIbdCKbbnsci/C9QlcH5DIXle7c7gPyHxjUwr1T++TEFNAE7a2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510731;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Imy3OP+1pNita0hZO0+YOohT138J6UZgLtdv2dL1xK4=;
	b=4Q6qJSojDvR7OAZakoLoaAj3K0IDzYKODSaql2MlZ5JehiE71EHU1yQx4wrrN6qmvZOM
	 z8hNPR7gjdsQjeEfvqy43NPEyYmOTl3mQ0cE72+C921qYgifT9AIZZRtksxcnQ1A3BXmf
	 gyNC0CNhazpk0YJMXJSkg4DdnIJd4kY30A0dSPve+Qs9/j9jBZzHklBMGDouvma6o0VJI
	 BKUrzi7GEcA2btGk4TVQETEod+fK0KC01pOS45JfNbwhoswWJ3KZm+tlc80UiwXPaGUrs
	 OfFwh6TAnOIrP2Je316WE/2U92BxrCG5R4h1jGLaH30Bc4H/XrWQOTUT5h8n2HsJKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn4NOKud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3E9606A31D;
	Thu, 17 Dec 2026 12:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn4NOKud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE7A1F00936;
	Thu, 17 Dec 2026 12:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510731;
	bh=Imy3OP+1pNita0hZO0+YOohT138J6UZgLtdv2dL1xK4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cn4NOKudiluGas8g++I6tXkcrQEz8PvW1Th/+l/V8hu56t2X8pnWp5Kyk6H/Wm0iM
	 prTvJA2vqOxCs2leVWxX6rQJh9jv6oxinEwfGNzYAhPGEbJzIH8gaU2MVZeYbfovxY
	 c7wxb7A7vlwb9S8nf69pC/F7ROEpyWyYzvjnaNGMGHLDxydGS023SMEyFfb9yU5aDW
	 G+dMgVY14R/tsub8QsE0FjLWJSRB5qMcMBflxW002L0wNTJvGmlWPaclsyWIbziOQf
	 ZbhESrtzZ95JisOf76HpAjxAVcTcemS8k3NPRysdXyIV2mNzFvCfzrx/bVS3klL1ik
	 b+09knQM5TBIg==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Edward Srouji <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maher Sanalla <msanalla@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
References: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
Subject: Re: [PATCH rdma-next] RDMA/mlx5: Expose the default Q counter set
 ID in query port
Message-Id: <179751072826.700886.14093099142312756999.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:32:08 +0200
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


On Tue, 08 Dec 2026 19:32:58 +0200, Edward Srouji wrote:
> mlx5_ib attaches verbs QPs to a per-port default Q counter set at
> RST2INIT, unless they are bound to an 'rdma statistic' counter. The
> port hw_counters in sysfs and 'rdma statistic' read that set.
> 
> DEVX QPs bypass this. The application builds the QP context, so
> counter_set_id is 0 or a private set, and events such as RNR NAK
> retries and retransmissions never reach the port counters.
> 
> [...]

Applied, thanks!

[1/1] RDMA/mlx5: Expose the default Q counter set ID in query port
      https://git.kernel.org/rdma/rdma/c/7205bd5ce20895

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

