Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765667;
	b=IzBpI4yGNUsG9rZp6KVbHywHDZu0qFr86fudCSSMG/w7DPee8GqVD/tKsdbgidEFG0TB
	 VxgVSbSjzsXX5igMajGU5GSTCH9DCb3hD+u1BMk41RKzTnlH4RbP8cyv884/vcc3G8bNA
	 0Q2rPcniSMvb/O/Fqcxo/c4Bqf9FmXgWDVa1VZKM2XaY1UFc/MksFZBSDwADwMfAegdxO
	 BxJfPusA57ClHoHClTDs2+3cpIlbNsM66SWUcSisfE8Zg/75eoYLQzN7yZ0lbNlQmsdVp
	 zNBx7HLGtAWMnUdHQlKghV8CAAwK1By8OtpQiHKLsxBj2SfN2dbRZFYhWxW9fsBuu6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765667;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6RNhJyxCU3rCfMW91/YBUMlwXTJ4rOLkSrk8Qp5/BIY=;
	b=vXgQoVdQnnohDkpCi3Lu66ZgSFStIbAkaWTL5uF7fyyFcjcvhkO60gTEyvrexJv2X76l
	 Q9gILT5l/qNocR9o2jlomTekrV8Dca+tFemXWF7qWcMOif5oCCXEIBueHUYhqA1imYrME
	 +SrkFU6obej1pBv8HRG9iNtmCkQVkvVf6ebvV3PeUFrGVY+TQW0tchrazBAw4FUbJF8QM
	 Q8tbTlGvxiOjPnO0ZwAzBgd5U579OTRw40glSC28j5ovBx9fkVbd+Xw9OkGYPx2rPxoxN
	 GnxXOBUaoDcWADVJQWnoLLrDI8Xy2crt4t18dnyxToDzxN1i6eM5BgP7Y+Lu2CtgJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAKh6ZjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F01606A31A;
	Sun, 20 Dec 2026 11:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAKh6ZjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14781F000D9;
	Sun, 20 Dec 2026 11:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765667;
	bh=6RNhJyxCU3rCfMW91/YBUMlwXTJ4rOLkSrk8Qp5/BIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dAKh6ZjL2e/QeLJ79kH54KrYOh4/tqCJavcqXxYxBBEvlJfm262/glugYlNIMPGl+
	 XNNL9haZ2t8sSy4AWt7/RdZ6aADxn+inWJR1zFuEtUXf0eSzPz4uqXNmTimvm0zTFQ
	 /zjoOMq2XTovkqqUJdwV76aVx6ekoyY2nwY2Z4pEhKns9CY0grgcLnMIwQzL5vrG/a
	 ysEGWlzl+ZSaknd9kkrJol2hB4b4YKH+5l4QxpMSH8HTUiod9pqa2FepZRhb9wsRWJ
	 lcvOp43YhZFj1gSyP4yVjwrG88RzkMh8s/VCBQQn+xobnGzAuLnuRuXunNAWkTSJYV
	 refHhYb11l6QQ==
Date: Sun, 20 Dec 2026 13:21:02 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jacob Moroni <jmoroni@google.com>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca,
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com,
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com,
	brianvv@google.com
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Message-ID: <20261220112102.GE21659@unreal>
References: <20261214234204.3449583-1-jmoroni@google.com>
 <20261217142100.GZ32164@unreal>
 <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com>

On Thu, Dec 17, 2026 at 11:06:02AM -0500, Jacob Moroni wrote:
> > Please don't target RDMA patches or series at mailing lists outside the RDMA
> > lists. CC them or add them to the To line instead.
> >
> > Thanks
> 
> Okay, will do, thanks. I was curious how to handle this since the irdma
> patches depend on the idpf patch. The idpf patch could go in by itself
> and would still be an improvement, but the new events it sends would
> have no consumer until the irdma patches land.
> 
> One complication: the idpf patch depends on idpf fixes that are not in
> the rdma tree yet, so the series does not apply there today.
> 
> Just to confirm: should I keep it as one series targeted at linux-rdma
> with iwl on Cc? Or should I split it, send the idpf patch to iwl-net,
> and send the irdma patches to linux-rdma once the idpf patch lands
> there?

We can use the same approach as we do for the mlx5 shared code. We choose the
target tree based on the scope of the feature: either rdma-next or net-next.
For RDMA patches, we send the entire series, marking the shared patches for
mlx5-next and the remaining patches for rdma-next. The mlx5-next patches go
into a separate immutable branch based on a common -rcX, which is then pulled
into both subsystems. The remaining patches are applied directly by the
respective subsystems.

I can do the same for you, as long as you clearly ask me to do so :)

Thanks

> 
> Thanks,
> Jake
