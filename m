Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151675;
	b=pHZ5rFhAXGEodWP53u3WbPVazqgA/3Dq6rNiLzWvLOEYAM1bvaiWakR3qI6D45B8fDil
	 5LlsvcJ1cfSOCvWQmU/Bl8PfZbxj6N6vzhY5XHCKgTD0fSVKyQR/lU99tNKIF3u8mFdE4
	 aX0+jGBplFotmlcrGPX9cAzrPw6KKjB+sFgK/vXsX+OBCNqd54j6nG+Z3el3B6UPvlIoZ
	 GRLgUW8zc5lvbrQ2/CpP9KhkjMIm4vzTMTyiJM9QcXlmUKTFBJ09eLdyvp/HwttCa53ZH
	 HlNId+F284fwI5JaluRvdyOulzHyAST/fFC8Cs/LCS03qC0h1kDQp+VGqVUYjlD0yDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151675;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=8BF3+gfqx6rOkXZ16pk+89W0q8nWEHVJnS004kytbyk=;
	b=WEyvW3g6dEIbU02WpIpUkj7na/ZMVAzzHqbYywHyGbROOQ07f7StczBDo30ONcyyUBb4
	 aGtbZwxD02OpvhV0FBE3ZMqX/rcrwdVAOfGNkTvKJGisfHB5wFr/agmwg9RuL9KTWTkmn
	 vL3iI3UFgsxwQI07Cw7OdZn46ZThD+EjlZQTEDpIQ/W8ItWQEaX9fF79IIQTFjljoqwpm
	 qbQK8LfyKLV78DOGCRUoMuM5iUyMHb7o2TPIcoVg4edGcSh6i1zCqr/ene4hgc3cLvF3+
	 G/ZbPLc5ix/ec/NaX1M0CsDPQTs4vwsSpKFyrl9qQeTE+baH+ylvNAExZ6Or7S56zfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGt1gTKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C4C606A325
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 19:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGt1gTKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E5F1F00927;
	Tue,  1 Dec 2026 19:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151674;
	bh=8BF3+gfqx6rOkXZ16pk+89W0q8nWEHVJnS004kytbyk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iGt1gTKquh8E+UnW1AhjGMU0P4u9zLjQaFYejb4gEksMbaKrBZm9GBdMXcNSvHzb3
	 XVrNRK3CazaniaFzNO5M5WGG6VQwCv/v9gJyOW37htyflJ4+Rzuk1WNtBemHmtLeul
	 4VvGoammvSlrgsw1UElSDqd1O5/nAL0H8bzSqcAS80qEu2yukPuZjgD6MVAiSE1r0U
	 CYYc+fpuFSnmdgAWDx1tTcxbqAYPLYcg2EIMoV+aXDgM0GHKNrB0oockcgnnEbjbG4
	 9sJGebsF2p8mJydy64xl4vkxGNA6oLpRoFzJFN5n6+hmEmgSdo97lYHch1XVn58PEA
	 ic2AIeEJ9ic3g==
From: Leon Romanovsky <leon@kernel.org>
To: linux-rdma@vger.kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
In-Reply-To: <20261127075323.4099367-1-mjambigi@linux.ibm.com>
References: <20261127075323.4099367-1-mjambigi@linux.ibm.com>
Subject: Re: [PATCH rdma-next v3] RDMA/mlx5: Read the CQ consumer index
 under cq->lock when arming
Message-Id: <179615167131.438383.14006576391225744258.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:01:11 +0200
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


On Fri, 27 Nov 2026 08:53:23 +0100, Mahanta Jambigi wrote:
> mlx5_ib_arm_cq() reads cq->mcq.cons_index after dropping cq->lock, while
> the poll path advances the index under that lock. A ULP that arms the CQ
> from process context while the completion tasklet polls races on the
> index, as SMC-R does from smc_wr_tx_send():
> 
>     [  312.234586] ==================================================================
>     [  312.234707] BUG: KCSAN: data-race in mlx5_ib_arm_cq [mlx5_ib] / mlx5_poll_one [mlx5_ib]
> 
> [...]

Applied, thanks!

[1/1] RDMA/mlx5: Read the CQ consumer index under cq->lock when arming
      https://git.kernel.org/rdma/rdma/c/3eb2068fa351e2

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

