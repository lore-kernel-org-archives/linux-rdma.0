Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775761;
	b=dssMyX0v3ZJb/j8FUD7muwQ/1WDqwxGn8CsdaceEbzPmcspb4YOLzVWucLOXGEWhUHqc
	 35CCVhu5BFuwowWPp24mS8cyULSnCxspYnQUM/f4ThYYeAroNG28zqhkGvT9MMeqB2gOU
	 lGL3YhWrBo01LzoWcMvzDOsUxBwSnybasf+O5NAa1ZWEdXjtzg0DQogJ8yV6CEbhDevOx
	 A3gE0VAHbAe9fztXPTwsgjK5myW48njL840iEgNlFhxyMieNjW65e1bl3bTOnoDe85ZBR
	 SYGnFVOgFMEEoXzW98zPrN3aYQ/Z0gLWLKMDfZ+lrFl5bK11tvC97YbT2mVQroxrHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775761;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=4v4FviocPrdaA5kKNxzG3+Hhj1qKWRDr+UCd12c4Vcs=;
	b=5UT0Y5t2IODON/xCK5dF3Ra8HwBkx/Gumncd7vYhieuKeemnBOx0rqLzwA/BcXjTr6KJ
	 B0ENTbr0gXbJni32CXQid0jKutIQHHQJMP+WAkf5LzumjHPqHea5tVN9972y9+VVjMrdY
	 M67QdZglfn63/7e3w9OUGcGAfLoB0eexzA4XvL1inyhpTnrxR7OCDKFgn3ptLSLxC+7cK
	 WkJcifq6OzXJrvYIsgxgCiAvx6eLW5VDgeIOjay02WvEtwkWZuKmo/Es1E3mIR7SsWbd9
	 hMdDQ38wFur4Q7FXFdhpeEC2zX7P5qgwTgRW+D25CDWoNBDb8Na36+HMoEdhLcRnlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2BphLlh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E62606A325;
	Sun, 20 Dec 2026 14:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2BphLlh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6931C1F000D9;
	Sun, 20 Dec 2026 14:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775761;
	bh=4v4FviocPrdaA5kKNxzG3+Hhj1qKWRDr+UCd12c4Vcs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b2BphLlhgMOkoHaZtuebiaEACG+qsiXLoR2Zg+14e1S6PBLseLZInV6bumpXgmuCi
	 09jbn8M7JZP7XBVYgdgX7UArNoSJegOL1JnF+FG5N0l/kUCIBkOSl66IPh5Wb4JAOi
	 EUlVtAlux57vxjA7wB6nAR639QMJIDV/CiGita8oYDRZ6TIqEoco1saW3Oark6V6NE
	 EiqDRAePW/xDg1bubKyhREdjr7PAsKHTB/lgg3fmCSloFsaY2KQn7/aXZhpcg5ESo3
	 QjVrT92n3jrQUcnP9QtZQ2c6R0A2DZh+A6c//dSeERuGLzFUBGX7a4RHBRYVZD5gs4
	 zIVZ4FS1ktkWw==
From: Leon Romanovsky <leon@kernel.org>
To: dennis.dalessandro@cornelisnetworks.com, jgg@ziepe.ca, 
 linux-rdma@vger.kernel.org, Torra Sowmya <sowmyatorra@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261218064908.5448-1-sowmyatorra@gmail.com>
References: <20261218064908.5448-1-sowmyatorra@gmail.com>
Subject: Re: [PATCH] IB/hfi1: Guard SDMA sequence trace events
Message-Id: <179777575606.81287.16300313804018655156.b4-ty@b4>
Date: Sun, 20 Dec 2026 16:09:16 +0200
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


On Fri, 18 Dec 2026 12:19:08 +0530, Torra Sowmya wrote:
> Commit 7724105686e7 ("IB/hfi1: add driver files") added the SDMA
> sequence trace events without the CONFIG_HFI1_DEBUG_SDMA_ORDER guard
> used by their callers. This leaves the events defined when the option
> is disabled.
> 
> Guard the event class and its two instances with the same option.
> 
> [...]

Applied, thanks!

[1/1] IB/hfi1: Guard SDMA sequence trace events
      https://git.kernel.org/rdma/rdma/c/410c0472819dd2

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

