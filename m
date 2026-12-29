Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586061;
	b=COpoDEhfU412UhsbKHHdFwxpbWWsAMNWVHE+DTU5clsA8OqTD61pmbAiVkBrR5aQ5T9a
	 e0m9ciqiEFJg405SsY3zFabRW149KwzFfYxQaUvtcBXuImml+3YP+Ml1i4J+1sQTaQP+B
	 79Fe9XXXzFgfm4n+CZBwXlWNTmI23udf0tv5qDSOuF1wozhtcd+5+JSnwUMafyJNaLGZC
	 /4LWUtKWCkA6kM4hJFrfMDSRpfXGeNwieP5krAZqF78JNzfeoqIY1viZ1rDhyP1Jp8hAG
	 NEyuUpWdpnQHqJp0RogJjyYniGZSBRzxRAPK/yvxYSMT7jS734FHzrc5a+vfZzj6mkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586061;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jXJ1xMHiMuKJS0ceVm8ChtWEFDxl8hF4ADxN4Oa8Ww0=;
	b=c2ZzkxTIGORN6VB6IX2ZvQ0FU0S4cODqCBlq5gNWtfREaemUkj93CLoHUVM9DN1tpWtA
	 x58ZKUn3cVX8b9IPJfb69gT6aJoE/PokM25coYaAg7N5LnpZRSeMx2FaGKetxwXqS2z8z
	 kOgwqC1d3hHhYRREgh6yLk9eTUHwiB5a0qHm7jgUB18Ird2zfXbiq94mnCZVJfIJ0ucoS
	 EJMCkJ0w8QkXbOKtPcYKh0/cvA9wlsS7/WIaPPWy6BwnmQNjRTNUxCL9WayVprnfWKwsU
	 8sS0o6HRJ8O9XLiU7vvTLjPhisjhv5ROV9RFk8Sn+DDpTLVPKPHLak5fLdyvQWghftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7HwAnpQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EB2606A31F;
	Tue, 29 Dec 2026 23:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7HwAnpQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 738141F000DA;
	Tue, 29 Dec 2026 23:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586060;
	bh=jXJ1xMHiMuKJS0ceVm8ChtWEFDxl8hF4ADxN4Oa8Ww0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=g7HwAnpQTdEoaeKqXQQ0z5ZBJfnm5NtrPYLRRYtHmV6E/AReRenxrY8jEGe7rDt+a
	 wNf9qJmq7mv7XOnj7S9Eb+CU2zHfkLn8Xpx8KYlRpmjE/NG+408Ana4IxhLJkkph7J
	 ksIb/Va4yiZ/Ag+6qLVD5kTl93f2LhfhnT3NdbYJDh98Jm1GoSF6SIc5xbrN/V6UQT
	 OOqXFaA4cXCDfkxVSPkKwBH4PnnnLNGhPqj5JdoZZoR8oLk2mwvxTSNhpM7/EhSeY9
	 zC1659WF+P2I9/ZrA3pz9qAkOVgkgj+kdmtKyLP9Gt+0D9fztM5G10zcBAhJk+LgCB
	 qD0zdk3OQ7zmg==
Date: Tue, 29 Dec 2026 15:14:19 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ziyang Yang <1762197443@qq.com>
Cc: netdev@vger.kernel.org, Saeed Mahameed <saeedm@nvidia.com>, Leon
 Romanovsky <leonro@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark
 Bloch <mbloch@nvidia.com>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: TC, Fix sample restore modify_hdr
 sharing across flows
Message-ID: <20261229151419.2206b998@kernel.org>
In-Reply-To: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
References: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 23:41:48 +0800 Ziyang Yang wrote:
> mlx5e_tc_sample_offload() derives the sample restore object's obj_id from
> the restore_obj (sample group/rate/trunc_size/tunnel_id) via mapping_add()
> and looks it up in tc_psample->restore_hashtbl keyed only by obj_id.
> Flows with identical sample parameters therefore share the restore object
> and its modify_hdr.

Please address the sashiko claim (either in code or the commit message)
-- 
pw-bot: cr
