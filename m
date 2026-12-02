Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199882;
	b=WlRURZkrL1kAzhQMHEuGbTRajuwrCWfawsDStsuIqKGxlxtXpatUuyDx06IyM6Mc9lOJ
	 TBxrKEqtXIICmy/qLUDFXVP4YwHfod5J+yHJPSaoffeBkUaG+5zANr4FwkrC98e99G2hy
	 hJXEsb0EhTqeJuiQxSybcpvw9rRA5XwUmieokQjDQeK6aI7NnxbFMxR+7F4gIa5fRM4Fu
	 zAG8/ipyigHzRkQTS/NrZcaziGkuFBb3Cib/F6SL9Syk7JWlg8BAPHxdOQGNdogXDPdPR
	 6gUiC3MakpjfB2uqyYKcj4Pbahfk+DOieHnzhkct9XOhOjTHKW0m3gu9EXTXzY7WI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199882;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=UCKndZKWD8p2FtwGUcQBZy5sAyPDD8pHuVWAfLYxAro=;
	b=HRbJOJLflB3sYougVu5fxJ3xAjhuizduJUt78uypqA3UiZF9r/0poLuSTGVRiD3aMbMJ
	 qyct5jSBqWeWhl7Pl9F+ksa6ivY8FHjClR8CEPakJwMyV9z6EkFj6rk0TmJrVlKrSKEki
	 hK3Co+rJlSNxmvH8c9vuUTJxU+4nlxSMsbKaCa9Cp6dDOHW3eNkCHFMmScYMTexX+Bg0M
	 /kQvmvkezJARTASEToAllC8P0xgJBUPbt+eIUFe4rHEHh5QiSDmypcrUNk9Zgs/hTKEgU
	 iSXek3Ni90fRZ0Fo84S0Y6Mo9UdbCYYScUcjqBV8M0Xe7QqPDZJbJbpckEynf+x8vVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2ELhQNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2545606A322
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 08:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2ELhQNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70781F00893;
	Wed,  2 Dec 2026 08:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199881;
	bh=UCKndZKWD8p2FtwGUcQBZy5sAyPDD8pHuVWAfLYxAro=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=i2ELhQNhMQFIi6vPy4736KCClLQWf762QNxVXYlOCT3qGsMMBafWMcH6qsdo5Tp4e
	 W3RQRbjSxVuqTSwINa24zkiKePQTWV1hER+1PaLMP95ZF2QuykD3SpPOA9D+B6B2RU
	 JvAIdyNl4zV/z0SqUYCfjDS5qu4KLc9be+GZHVDmSgYDjO7ecfq0F+XO01xG27oUGG
	 8zjtnvxtJivtmBVmu04/E2TJcyeyOrSjAtaXojSSZD8uH4Ysee/EpcQC6OmkETodxD
	 Oc88wv+M2U7xHW7fqamYj7DA+LZEOKvHhwee2AOWBfWmO1WSawnI2Yehpypoo+QziY
	 01b2R0sybQx8g==
From: Leon Romanovsky <leon@kernel.org>
To: selvin.xavier@broadcom.com, jgg@ziepe.ca, parav.pandit@emulex.com, 
 roland@purestorage.com, Wanhui Fu <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130071131.2304978-1-fuwh1120@163.com>
References: <20261130071131.2304978-1-fuwh1120@163.com>
Subject: Re: [PATCH] RDMA/ocrdma: Free the local key when MR continuation
 fails
Message-Id: <179619987806.567632.751430777110974879.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:24:38 +0200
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


On Mon, 30 Nov 2026 15:11:31 +0800, Wanhui Fu wrote:
> ocrdma_mbx_reg_mr() allocates a local key and stores it in
> hwmr->lkey. If ocrdma_mbx_reg_mr_cont() fails, this key is
> required to be released to prevent a resource leak.
> 
> Fix it by calling ocrdma_mbx_dealloc_lkey on error path.
> 
> Found it by a self-developed static analysis tool and
> compile-test passed.
> 
> [...]

Applied, thanks!

[1/1] RDMA/ocrdma: Free the local key when MR continuation fails
      https://git.kernel.org/rdma/rdma/c/6008bc4dcb3864

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

