Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742092;
	b=GLk+d3AqEeoNhxFVEhexGGv1OEtcesDgrNwlXHN+C4h68guQzQdqPvwO+PkQ0/SQiTXZ
	 mHrX3hMg01lNZPp7vNTJpG34W9I/yIXp/eqPfMH6ERmFczy9xkjXpxmOYjryG9+LlMzJd
	 YoVxFsg6rE+x19KgvQgaZENf+CO7rTXT4TgqUNcrDq0d7nHATJbgxGueLHP6pNVlkr+mH
	 nWlI5uuoDhEAeUrrSM8s2teqqoXZpxWtKMSzuxNpkUlzqs95NBJwb9zlZ8byW0ApKd7jy
	 yhMFaeVC58TQAbQdTyTDHDeHdkQFQavQXse2RAn5wHZ+XjDbl+rKVHXbuEIXOgRCggA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TbmgQHkfl4rerErFu6O5wBFKHCuAPGnnjOpsDjWP+OU=;
	b=zQUo2gY+QMSVWQctYRSVYVGqP0Dx+BJDtwbkKCHuBbPRslwdxFX/8afTjFgwr7HKOR72
	 M+sTxFjtP3N6X3yS8bq/AopwQw45enbk00Q3EczqZ/RSgyEnAx+pZthEMtd1aVNjv0JlC
	 k75VmrC1WRs8Shl5iaCeigpOC6i5A6/PzeBh10qpJoajrofyogEeaKbCbm1/JSMNPE6cD
	 e8qTOBSs4J0Uvctdj0hs9CrcDuEr9ezzVICwPKQKBMusX12QQZrqcXQ9E76cwjCsxfCgj
	 FqMfyNsgwpvMCLIgsAtvHmUbWc32x1oSlqn4G34oDlA2jamlhV2Ui9PG0H7/EynDY/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOKO9bY9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B40B606A31F;
	Thu, 31 Dec 2026 18:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOKO9bY9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71FEA1F000C4;
	Thu, 31 Dec 2026 18:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798742091;
	bh=TbmgQHkfl4rerErFu6O5wBFKHCuAPGnnjOpsDjWP+OU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aOKO9bY94Kgx0f2VufDFy33vkVRV0at0VXorwkZSeZ89VzAH/lFXk57Bl2HpRhGAN
	 bHAggWJRU/hnQ+RMV2putRtDgyGzNWtesAA+EBPw6XGzrkQaNK2JYvQ40hIwNkM3rG
	 7CLaDGlF73C4Z8MJGGm5hKr8ulFVa08fRUTu9HEjnNor7hoKpcI3wDNGkrlKfL2eW3
	 xsMG2BpMJLjO0/zBKaoNxGJFMIUN0/eId6PCfgYw19qv/RX8akSIhBPgc/xwJK8YFo
	 2i5UdYEWeEFfn9dNGktD/EJqDawOLMcAZN/8FDNtrfcXEieYsHKz5p9EKpmTRkQmwj
	 1cktZOzX9jNMQ==
Date: Thu, 31 Dec 2026 10:34:50 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, Allison Henderson <achender@kernel.org>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>
Subject: Re: [PATCH net v2] rds: isolate congestion maps by network
 namespace
Message-ID: <20261231103450.0587dad1@kernel.org>
In-Reply-To: <20261231.bug107.v2.signoff.ae034a255665537a@jaeyeong.cc>
References: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
	<20261231.bug107.v2.signoff.ae034a255665537a@jaeyeong.cc>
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

On Thu, 31 Dec 2026 05:07:25 +0000 Jaeyeong Lee wrote:
> RDS congestion maps are stored in a global tree keyed only by address.
> RDS-TCP connections in different network namespaces can therefore share
> the same map. A full receive queue at an address in one namespace can
> set a congestion bit that makes an unrelated send in another namespace
> fail with -ENOBUFS. Closing a socket can similarly clear another
> namespace's congestion state.

1. since you're just mindlessly posting LLM patches please don't
have more than 3 outstanding at a time. So you don't make the same
mistakes 10 times on 10 different submissions.

2. v2 patches should start a new thread not be posted in reply to
previous one on netdev.

I'm giving you a 2 month ban from the list, we'll review what's
already posted but please don't post anything new, not even
new revisions. Please use this time to learn at least the process
if not programming :/
-- 
pv-ban: 2mo
