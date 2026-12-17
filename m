Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511886;
	b=sF5iBvuC/3jqJCwsOpxx9oGm7Y7cxeyYuF3Uu0/i2wZGmJ2adt/ZvCY5ynmqC+BbwTXq
	 wEywYmBp8ig47dbvW74oUgB75nXPuQk1L/5JudZ6T4YDPZJcshZmqBKIbDhPQz4FYEzzI
	 kYGyiVSQ3NC7grMccpLNZp5K8dB1mNDuJIk2xWl0LOwTRgOFVtZRiePtTtQ2DMkSpfBqw
	 WaClF0UCOJ+vyqwBu/+6N7ql98eYGOYmAZAWe4DmaL66eX5SRSHh5RYSuiOsGB3VJ1Ndg
	 Gw1zebkOtWXQCRyAtm1+R4QFc64DXXgV9YB1wJV1t71+EMztM1zH+rKJwTxBY7hbatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511886;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wOd1TELwBdbVb2/WWLldmaErjehTZbSg/vzDMJYOOhw=;
	b=vqjLn/FpYWKTDvahKgY2z1L98MAc8IVjZltSzSoO0oLX3/1BFuwezHFsasXFsxGdistf
	 xMX4f6xeG1ZG/TjmxsxHiZ27c139P8kwcbT4t7s73Num7pJ3xuE0x/h+DKN9/0WCcQqVw
	 In+DVeutzb8KhzKPj02GPVajctDEE9otpxMeDVcvFjG3QVD6aSDB4AX3yyXOPwYVWNkDe
	 lhqvmPMZBWk9PXSlAx0D/ey4ScNe5mA1hxLBdRAdW5Ta57+5UCG4kFXyE4dmfTKsrLlF0
	 Lu95xPWwettMJum4bTU8+s99TLQWlsx82VVfwyDjcxpEQxZb1hxt/Lp36IlFY97l9mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzM75LRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CDD606A69D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 12:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzM75LRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3531F01569;
	Thu, 17 Dec 2026 12:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511885;
	bh=wOd1TELwBdbVb2/WWLldmaErjehTZbSg/vzDMJYOOhw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dzM75LRp95uQCaEqtiuDD/gznuV12TFXQI7kgHSqKVQtoAgeEl91ZWOlWh9nUDWGX
	 Vb5kg3tyWH4VxVUFt+paCoS1mbTmAlwh2yc+ffNfQ4QA8yot1ct8Qe01aPWua24Ius
	 7QnxQB0jipAY/kRB3Bh2VnNuuebaA+cY0DLcEuX6X+VYGg23g+g9rv6t4onHZQUJZX
	 7xzBxetQJ6MQsRC19IRoteXrhiu9kPsy/zPqEzvcNlLZKiTIeqzKCAzZwhzX8cWKZY
	 57sNhBt8+xPM07eJNd2VotwjNQuWB26GWwtXyfvhSSEM5iYOJSIkO1I93fgCvNyG2Q
	 DwZRklaElazxg==
Date: Thu, 17 Dec 2026 14:51:21 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/ipoib: Check that a new child's parent
 is an IPoIB device
Message-ID: <20261217125121.GW32164@unreal>
References: <CAJ3pJaUWWGZ2FLHNDDm2i=nbsV_XJh4LHobgUKvidnDEThkP2A@mail.gmail.com>
 <20261215013039.46454-1-z2ad0nam@gmail.com>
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
In-Reply-To: <20261215013039.46454-1-z2ad0nam@gmail.com>

On Tue, Dec 15, 2026 at 10:30:39AM +0900, Sanghyun Park wrote:
> Hi Jason, Leon,
> 
> Gentle ping on this patch. Could you let me know if it looks OK to
> take, or if you would like anything changed?

Yes, please send the patch as plain text in the email, not as an attachment.

Thanks

> 
> Thanks,
> Sanghyun
