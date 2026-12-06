Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576611;
	b=HebJjm5+F04sMLVcqB8f5CYVj/BnV56zMFlktHK0mSbCMHKD2FjjIGx9TnF46lrkNMsX
	 UHhJ8Oy6lg/9RP32CwdqBhyxuFpaepj91Rg56KJuMGBE8ivu89nJryHqjUVXG16rEOwmS
	 As9ruhFFMaHB0fSAwPWC9itJqve7/YknwDlVYWGiHwie2K7Hy7NYJ4f48/3cIETx6kPVX
	 3T2apOHk3ULbe4RujHTycKbWIzNe2I3UTTilkrYH4XTYWhQjTGRILl8Di8aYotwdzSfZg
	 QzR0yJpuQSc0QNwdNSxKJ8SdccYvafDrOrnwpov+bv1iuW3mTYZNrAgsQ5CT8C/okhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=f8PGSxmYBK0yCjFx5gejR0pUERzcB21zUfsGoLl8V7yBjt3s2TjY4MxsJWqKLTHeoqbv
	 ZR3NR5pmPr9sNSzdhEAwsdFQ7X+y8vjIr7vM8cQ6mi7Gy7Og2gAx4mL7kpQqD+pnvzrUk
	 hNwqpoooBz1fPYbRycKLHKSW6mGNQVIfQbJVr68jildRDk9dE1hOZlNLU7Gw2dW80hK8R
	 3yXPLXNHoCJ+TsVPpNBBdwIQVxsACLVO+2cpAI9jnz566eNQlT96gjuuL7mWYiDvWOiIm
	 D6tsZuQY2IuJ3PNdcVj9UOT1iz5sIv1yqGU780Y6tWZqV4w3OJqvOg4srl2Md07ULMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aelBTO+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB71E606A31F;
	Sun,  6 Dec 2026 17:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aelBTO+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D141F0092B;
	Sun,  6 Dec 2026 17:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576610;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aelBTO+OK7M74GWjyy2dVdh25FWeYj0E0ij0/yXKKXOvKT55oy7Pr3/ZROEjn8KO5
	 gG2ap0CUxROg7bi1ZTPlygtPxYf4AwQl7X5/r6V2nsyY1D0lXuJGrLsRiV/hc27NOL
	 sIEZI/FaguiJTfS0Y7FC/CtY6P0y0CV3q6UfW9hHIDg5Sm36+E9SyedJjCsP2T5zsc
	 pk5+CWg8LmVnw7GKKxydBybPyRjXUib1aqMyfWKe8tgpvNcUPCh9A7+PDbTtgXXZCY
	 AT2JRIlJXL2JlZEC9xrEpUwSCryQ8k7OWrzlFJNjhs7Gn5StS/hVG/ebF5fgZZbwrN
	 jOIKWTH9dQHKg==
From: netdev-bot+sinfo@kernel.org
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, dsahern@kernel.org, idosch@nvidia.com,
 ncardwell@google.com, kuniyu@google.com, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, andy.moreton@amd.com,
 alex.austin@amd.com, linux-net-drivers@amd.com, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, alexei.starovoitov@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 0/3] net: keep the TCP fixed-ID flags on the
 header they describe
Date: Sun, 06 Dec 2026 17:03:27 +0000
Message-ID: <179657660750.3307.5804082363620392286@kernel.org>
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
