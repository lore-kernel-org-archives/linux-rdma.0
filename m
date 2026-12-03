Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328704;
	b=rt9Y1ENxmxblADueSbwb15xOBLxV/pYTdx22bWGuwEXRNi14W/imvAMiOK+Ff5GI/TYa
	 rUesgwpvl/i4P9u5e/rqXbwsKfbUTfzIZSSEC7l8al3/XsTpKlYMe7kN/y2YW4Jkoaruk
	 uC09ozPsQaJcjD8WalHpH9m3blXc2zKRPj5Zwvm8bpgJvf0ULqd4+XYvn+zt7Hey+Cj8J
	 FquuoGEY7E0RsXh9XtRSVYDCMk8/Zb7mD7rHGY5wgN3O2R5HGvZAzLTmYSbLqUdTcj7bv
	 zw3BNlKEpG/ud1VUOSRatXi4Tn12mSd4U/u5yOI5S1zXHweTCLVWE6qwMAXJKNJokuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328704;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qYj6GCX8ehADoYHINzhEghFuc1EAiM6gqH/ZjUSxH4c=;
	b=eQ8htnoo6EFYMUO0IaMYhCq0WbjNYekpfR6BLZ9/7XEZl63Hx/VL6qbaI+vbLKKt7Xy+
	 x2TLpegpDzRLmffFFDQZjNPQZIBMaYnSqLhTN4LLsrAou984y7LTJY2Ijo9T+Q8SF66dq
	 zxDC4SoiYMlD/2j7WPQyVczExNa4ptFjHF6KdhTJVEoHt7Ma/16gwTS0zyRcJmUm7ZCUt
	 6hBUNLCzGjchQNYm525SZXOWOkSs0qblOHPOyscTAHUh27paaglscTOjuKIYtaDYQduh8
	 tDfOWOolcC5NwJVAj2vrwTg4qkdxK9bMx4Pkeyka9ovpCPoF0bwgVctndLYZ4rXL8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOWwO+LX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10163606A322;
	Thu,  3 Dec 2026 20:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOWwO+LX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101DF1F000C2;
	Thu,  3 Dec 2026 20:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328703;
	bh=qYj6GCX8ehADoYHINzhEghFuc1EAiM6gqH/ZjUSxH4c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LOWwO+LX207xB+abzXZQqPz8BIf6Q8t0i+va5P4cZyt4txxAvjM6gqNyARwch+5KE
	 FYSprHXSWylKD6FUih5P3PTzT4+PZBibCdkLPiAuoEqufqfSrSH6Pxnb6XGzDS2e/f
	 46vqp1UmPb8CW8ofh6KaWCP0HpwvbamwB/CfJHuHnza44Wu+WS8BfBYlUQGIcIyZqq
	 JCEgqe1r+w4IE10nm+ePOIORen690yetPEUBgAO6bXin7xl6yXwYXgYwH891yzHwH9
	 ZyhG64Gbk/B3LOf8l612Zx8IHZ3APCZqjRbEBZGk3qKGdh1zIClCse6/C3bIfwj+Cy
	 o8MmR5Yo55xBg==
From: Leon Romanovsky <leon@kernel.org>
To: linux-rdma@vger.kernel.org, Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, linux-kernel@vger.kernel.org
In-Reply-To: <179626775864.1539648.17310868641558658819@jaeyeong.cc>
References: <179626775864.1539648.17310868641558658819@jaeyeong.cc>
Subject: Re: [PATCH v2] RDMA/irdma: do not acquire zero-reference listeners
Message-Id: <179632870051.1074721.10117541627367595300.b4-ty@b4>
Date: Thu, 03 Dec 2026 22:11:40 +0200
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


On Thu, 03 Dec 2026 03:16:03 +0000, Jaeyeong Lee wrote:
> irdma_dec_refcnt_listen() can drop a listener reference count to zero
> before taking listen_list_lock to remove it from the lookup list. During
> this window, irdma_find_listener() can find the listener and call
> refcount_inc() on the zero count. It then returns a listener that the
> teardown path is about to free.
> 
> Use refcount_inc_not_zero() while holding listen_list_lock. If the
> listener has reached zero, skip it and let the teardown path remove it
> from the list.
> 
> [...]

Applied, thanks!

[1/1] RDMA/irdma: do not acquire zero-reference listeners
      https://git.kernel.org/rdma/rdma/c/1d51d64fd95d2a

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

