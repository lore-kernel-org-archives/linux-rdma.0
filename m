Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775742;
	b=RutkfUb3U1KE1ooZJNR6DuCAYthlFcOAAOA+4hakzUZbHfOWOj58k3bDedrQUPbT8ruH
	 /XOJwNTOsFLIM4I+ExT0X59pX11AsNh4uV8P1a9aOZ0yOaOC5MBky1Ihhx+C95Q2pABYM
	 xlGakxUv/938jtU9AXZ7TObTM1Ljx9hA4/lrNg+SWOH5tLQ/ulGc1ZwTJ7NAQ68oez9la
	 G7lY9bJpYz6G1epCpwMEBlmiltkrm+2Ottzrszd+OI1w20kwwhWc2b3Dw34bEfe1XoeuO
	 9JWlN7cHbzxeh3LXbyNPWzMpZzIWWEy+VfqiML7ahBsDRZnp3qj4hwEwnrRafGE8sgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775742;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=FJOegD/VD54SH+9/vl/2aZNuJnou8Zo6ZDEWOfvv0Pk=;
	b=Sw8EBESLlW7fEuxKQPf5YyysdvzfA5H262Fd51FXaVD/nmUbsHj3bpdlXDgpK64nRYCg
	 KkPNm+0RGD9PfxVeWOgtQD/6R+uCqnvzcYzxJOslXmLb6ExIrwkcXfs9fAh4LgfjC7IyW
	 FYub6hmrznEX+lg1nDdjGb97td1+pIi0QVDp+fyogRAoOcTdFQzeDzaXGpFsfGzSI20b2
	 Gc1XTI9cBKsj3bRXxgacRM7sa85qqg/3NDdRzLP/TxvAh7UKCT2194wVeF/Bbv7qbkvXy
	 l4J3lpuhlKcj9BeBfxadmZ6xbRmks7MD+0/xTpwgjNWJazjtaB0T+/o4P/m46q0bSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lP2l5qrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7EC606A31A;
	Sun, 20 Dec 2026 14:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lP2l5qrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456981F000D9;
	Sun, 20 Dec 2026 14:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775742;
	bh=FJOegD/VD54SH+9/vl/2aZNuJnou8Zo6ZDEWOfvv0Pk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lP2l5qrQTOhmZpNyQr2UiNOXsqaw6ZnFOCB5h7dnjD9Bhr2FXfIT8N70ud4gv3/SQ
	 dLSyHneMd+21NHY5opP+zywMnAk/3nZfPf4A6VrBkvtNffxTDFgcVBnwMUm854EgUY
	 d5utQS1hOy9A3lOFG3SznTy05LBiF01L3osyF7LuDKpsq6zWpR05dvS2JDzboQBrKG
	 /wWXAUuN0NutB8HKeOCQkaP7IzSqI4vMxORbKO0hIDDl7GxfERo6+2BCgPUWACSpYQ
	 Xm6L/HTZBl9yjwZVHfN910Ml58CogDklASriZMMSxQQnWCdmQA/upfAwpRiL6fZcSM
	 I62fRD5/0c6mw==
From: Leon Romanovsky <leon@kernel.org>
To: dennis.dalessandro@cornelisnetworks.com, jgg@ziepe.ca, 
 linux-rdma@vger.kernel.org, Torra Sowmya <sowmyatorra@gmail.com>
Cc: kaike.wan@intel.com, mike.marciniszyn@cornelisnetworks.com, 
 dledford@redhat.com, mitko.haralanov@intel.com, jubin.john@intel.com, 
 dean.luick@intel.com, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261218063927.5062-1-sowmyatorra@gmail.com>
References: <20261218063927.5062-1-sowmyatorra@gmail.com>
Subject: Re: [PATCH] IB/hfi1: Remove unused trace events
Message-Id: <179777573848.80567.4981681538095476222.b4-ty@b4>
Date: Sun, 20 Dec 2026 16:08:58 +0200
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


On Fri, 18 Dec 2026 12:09:27 +0530, Torra Sowmya wrote:
> Commit 4bd00b55c978 ("IB/hfi1: Add AIP tx traces") introduced
> hfi1_txq_xmit_stopped, which has no callers.
> 
> Commit 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
> removed the caller of hfi1_mmu_invalidate, leaving that event unused.
> 
> Remove both unused events.
> 
> [...]

Applied, thanks!

[1/1] IB/hfi1: Remove unused trace events
      https://git.kernel.org/rdma/rdma/c/456488ab48ec7a

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

