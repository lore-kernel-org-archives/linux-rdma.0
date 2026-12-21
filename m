Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829806;
	b=fYIdkyz+futVt1HOuLd4TsraS6zofJVqK6wWMqE22p7QEXQ/GtPdWBauOT+OxZP0V6w6
	 ZjJtFd7br1NJzDEfCJG5QbDxXPewFLbG3xMO9vLF0yEaZ4y69mG7CGIkrSADgdYdAJRPu
	 AArAGmZ/qRuFFdmbS8qZRfwS7FSjzGucTJbl8SkSinYm62vB0C5aCdzSm89ozlAIeSiRf
	 Nf4bfz6ffcqwFUOYK/DhSfwmIXgX6SznhtqaGibCNJVHTxjfFJ3iTJD9GaLRJ3RvnR69e
	 aHi7q0OnW6nDij0zjl8S2fMSuFdBqiCJXTImnT0RB7Tmv5z2/JHKKXDdcT1cQ6qnHZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=rxRBhWv5enYFHdtCNFV+OGAyQbhr8+xmMhhDy/yLnaJ943Hs5L100ZHuauaQ4hjpi6hN
	 AICVXZirKmxLEpKFSUJNLrtlvtolBXz9lXTNnN4ZUZpe38RUXii1ja1AZ5a5hNZWcncJS
	 ctZbFovJLqAyh0gCPoUHsXPN4WuO2mYl5v5E/+JfeLJnQ1k/fmcByt06INS9wzSerScEc
	 3HuVPvoWu8au1t2mXmsbb+SZB/eW+aV5gfsFRWZVnRRMoUA8IMYmkr2MBCalSfFfj/WWP
	 3eJ/0VJv9VH+b7/or2HQEnm/y8K+FiqFvuL/C3qbnLhAZ/lRO9BEFcFcwevkSuGXe2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A49YVeOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75167606A31A;
	Mon, 21 Dec 2026 05:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A49YVeOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6A921F000D9;
	Mon, 21 Dec 2026 05:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829806;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A49YVeOCdsoAbg26+vj4d/KbGeOakjZ0OL+tjiIEn5VgdCEaANN1a8F9pVt3AVav5
	 34HlKAMgYPrMz+1XlWHbcGjo+7qu3tbz23JKya2UM7Ql4XDu+FtIuJLnX8uR7cMyD5
	 t4EGPVDRtFneqgG4yf8aYRX3w8YK9oPBslTnCr83RvY3LmFLTapxgVlmvuena2qriY
	 VcwFoNfOGFmXQqXbPfxE1+6WHcps4v4zD65jeia5XkMRuRHqZDCKuiboEOqtOTYYI5
	 RLjdiUXrObFas+f5Y1V5GsfKjeuF44ZYKo5PUZxthN07JjB+CEawJyKPWs4SN3SxqU
	 fZKGnNifstHYQ==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Allison Henderson <achender@kernel.org>, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, netdev@vger.kernel.org
Subject: Re: [PATCH] RDS: IB: add smp_mb__after_atomic() before
 waitqueue_active() in ib_frmr.c
Date: Mon, 21 Dec 2026 05:10:05 +0000
Message-ID: <179782980539.382735.8700509052870197337@kernel.org>
In-Reply-To: <179782946959.3834726.17763956132490940743@otcaix.iscas.ac.cn>
References: <179782946959.3834726.17763956132490940743@otcaix.iscas.ac.cn>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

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
