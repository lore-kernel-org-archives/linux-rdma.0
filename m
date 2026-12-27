Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356666;
	b=rEIuJ9b8z1RvQTrFKvMXKuvcX1MGXpNqKqETM8pupeX72Z+6UfqYZHQkepAsKba91PLn
	 wZiemK1vF5WGJeaPc9CUaC/DsP0B6w/IWs/AKtsWqp6+CTZfZiAu2lCMseB4x3OIR7BO1
	 +XiY3XmPvPyto8t7CUx3lCpkm00PfqhW4j7wC29wr+oFNNvjYwbwvrwG4dlIlim9a0lmd
	 H0X8eDfbU3P6CUkfSsHj2Rl5QxshKxYPVnAhFRytnMdSnImlUHRW7qc+R0cH2P2uCtlSs
	 DmKNL1P8lVd3fT1+rlZH4zmBk0SRlPzhwhVqyjjBpohkGvw05Fcc2r5py2OfB+7xpHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=1AxY5lGEETYlpFg1PLXZgPQKccpISf9YA0HJfyRzLKj7Lkk8TBLTVhOQpoOU5sCuMJ3D
	 CNgNuZmYokDo8ff2r496yVKCfnGAQ/nSwo3j6T5C2QZFG9muVVf6b/L0w3FNbU2K8IFwQ
	 shGMJee00lY6VRv6iAUXnKT7xPPGfQjkEvngjbNHEtnuwvUhaSquIMDtbTTh8kNTZyOli
	 8oXUTRhi3UHnE/lx2lIUL2U3oE2OnqFudYfFaGAmk7kJJ0wOrOFvT3b5pDFd1T8A/kAjz
	 GfKpRo7XH9D+hRCaV/k+kit4l+KHGnt1VALMVsELSB44MRv5t0kGn0yaZZPupRO6BLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvconGtO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA13606A31A;
	Sun, 27 Dec 2026 07:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvconGtO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C954E1F000D9;
	Sun, 27 Dec 2026 07:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356666;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lvconGtOjQjvfU6Qcf/1Da9gnhUorHfwa5QS7JLZAIJdakD/GciJ03kU001KIH7TX
	 xIpy+AYvK3ZP1O3dZk5wgaHRxmk3o2o68fhEvMXiK68qUKVWrS22w3qUK8lsfsXPS4
	 gjb/i9UAGxaE8THRqpL1nVgvU/ENBdJ7YU3s94POswzUll914UlDDjpCzGAdHC3Tlt
	 nRklmcpCFdl25VUfIHU7QgcvPKPV5GR+w/RnGEYL+nkgRFW2nMwSmsnbw60GYnrXEV
	 4wgWImVsC+MmOPQqIeAnz35ZWGmzx+dLnJ80aMVCSQzp4VDUDYcAlWOoDMn6BwSPpM
	 3t59dCwKssiow==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, Allison Henderson <achender@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] rds: isolate congestion maps by network namespace
Date: Sun, 27 Dec 2026 07:31:05 +0000
Message-ID: <179835666539.3287.10424413375731139789@kernel.org>
In-Reply-To: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
References: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
Auto-Submitted: auto-generated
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
