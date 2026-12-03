Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325612;
	b=dip45ck+//gbpl9SVXFVVOwYPTyY63l9EXBg3y/x3X/eqll/fOJA7igQD4MccltgN1qr
	 Qvo0GgMualh9C2wQ7TIGffo+ZzT1EU/cZA6QHUk4FVx+7VuoCfHEBaol6EYnLRMsTiSAK
	 uimvKy73DGgW7KhGAlx9dByDhswLlJaLxuyYOBHweENvGUR0rnm5wbEoWxpEkXi+JFG55
	 gAFgdJmk/tkpO9Sm5KBjJ35uJDuy8WQvUf/Z9xaNvGqx8l0kkfHbp0Yg2ti43//eYVRK3
	 pHMa2caoQwd5yRi0VTri4mdlXo8DkNpZQy+wo1wquU+8wQ25N5B6Q5pKdeE26NPAuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325612;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YGWXvcBGUreiy7z91di0ONulJVgvaWge+CZWmq7yU5Q=;
	b=kOPraNhY3ULoclTCjhyMXpK1oKcMRbTGV1nk4MKXF8b5nYBX/XM7p9q4Qg75S8Bg8onT
	 43AynT/FVJj5lFNAki6FkDli4tbK4jNoJxLtR/KQcKkZgUptsLULsmy+x0hQvHUxq91L/
	 DeN9xrQlIeI7TP1CbQQ8OHpIblbAwitYA9MVHV51tBos9ywTdGmavLTF8YMiVPZ7X22MV
	 FJzGfWr1PrJfJ7b8wbMfnIOapQGGJCclIMC99b9fyy4umn9WAWHK1xaCoEIMkTJMNvGG1
	 I11lgFa7Q8G4UTqbIc6e7jovbVOEiyaiMpq6nOHZksL8j8WVXUrDvP2l6POkaCELLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHYP62KF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EAB60A2603;
	Thu,  3 Dec 2026 19:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHYP62KF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C0F1F000CE;
	Thu,  3 Dec 2026 19:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325612;
	bh=YGWXvcBGUreiy7z91di0ONulJVgvaWge+CZWmq7yU5Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OHYP62KF42jgD6XHfSjwj/bDb8PvW5G6YUmSFiVFKO8XsQ/6Eu4/MMjbpXymof3+u
	 IPmR4Hqu0sHXiPnQcBlm7+vRwrzNdr1JF6y4EDa2+vjeofmFGRkfevCISloQyvhjyp
	 DnaHk+iTatw5NbMSePXWWEnAlnnV89+FpO4iEhM1L3BxhWWMokIZBSduNlrs/3SXy6
	 UhZTSW+g+dfLCuZHVCpGahBb3SphsJQUcf8iVWqTHrPmxE4+RspqLy5WFKY7qqMGHj
	 5Zbswmks59YXtRFgygTCoMFvVBIR6+AgLlJhQs92p+CXPAU8JTVD1reW9JiGaRkV+R
	 ZjWbDRUqen+3A==
From: Leon Romanovsky <leon@kernel.org>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, 
 Andrew Stellman <bugs@stellman-greene.com>
Cc: Zhu Yanjun <yanjun.zhu@linux.dev>, Li Zhijian <lizhijian@fujitsu.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128140840.59003-1-bugs@stellman-greene.com>
References: <20261128140840.59003-1-bugs@stellman-greene.com>
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR
 pages
Message-Id: <179632560822.1055516.13345096923152884995.b4-ty@b4>
Date: Thu, 03 Dec 2026 21:20:08 +0200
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


On Sat, 28 Nov 2026 09:08:40 -0500, Andrew Stellman wrote:
> A fast-reg MR can use 4 KiB pages on a 64 KiB-page kernel, with each
> MR page in its own page_info entry. rxe_mr_copy_xarray() limits each
> chunk to the end of the system page, not the end of the MR page, so a
> copy that crosses an MR-page boundary continues in the same system
> page instead of moving to the next page_info entry.
> rxe_mr_flush_pmem_iova() has the same bound.
> 
> [...]

Applied, thanks!

[1/1] RDMA/rxe: Bound MR copy and flush chunks to MR pages
      https://git.kernel.org/rdma/rdma/c/6e7e8305f4d2ab

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

