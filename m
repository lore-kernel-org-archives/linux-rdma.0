Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296313;
	b=owh/amWQtOagOW65Jvdus5KgFlFvQh82TchqfkPPmKw+J552pTCKhrfC4953LjHNg89M
	 98lM7bsDNJ5QHNbS3F7pO8DkDXBBSISQe7J7Uzl8MZiSXkPkD19hJfiHKPKC8ZjXGCR1X
	 B4MmmQ1Q5e73pLHyvercX7XME7WCjVshzxDUUT2SvREYNEbvuP2ohRSDOpZ9H8iMBDhmU
	 zqjF/QghG3OONlpk/HGX00oB2AYT5f8xvqjpqoxppABISH+SvOx59WXS47ZgckMzHky3+
	 Z6+MBWXNG6fHEBiOkkRx3AjaShBwqPwVDFzfQVn0LfO2lPiUBLDxWSdiuEP5/+poX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296313;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ZOmFLo2dXJzKJZGJl2kZVXdO97p37/p/MiugqA0QISI=;
	b=dJe45ziMOd8Nhnwmafo0CneXj390nLZhVxDKczrEcQUoYVXmQTCNgNi1DsmnTnZ74Jit
	 jzHJU0aGsOqLLjl1pgtqdp20iJXPkMDgSx5XdEJoddo/Vwu4SlR1gRDf6/WxoO4sytbf0
	 B4t4kz/avhxV/qWwgsoimvTczejmVEbAM+V/NiLWNQ4k8p92a7Xn4q11E7KhGNhfbilKK
	 u3SeQHSkw7kYx+6WrnXcKf75NwDFljLPb9zEvvEEd+SyIHVwiUCuq+XBb/F71UN+3QHCM
	 r/WIrH1NincBg1AwKaNG9BjTJAkXei+QVs1aURa+aCoCd2sUrwqTAtfL3+mvWLdD2vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFmEmycy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D088A606A332;
	Thu,  3 Dec 2026 11:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFmEmycy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160801F00896;
	Thu,  3 Dec 2026 11:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296313;
	bh=ZOmFLo2dXJzKJZGJl2kZVXdO97p37/p/MiugqA0QISI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LFmEmycyjoQshgjNW0RsvuV7vl4t/K8gY2ghDvoisBdPkV7fiNawm68h7wpVP6exB
	 j8YX0fHtmxn4u8B5A1vi9+Pm5wjBmjXcBqpaG0lXdK44osAT2F/fqYOWkZqcqDOZLx
	 rTvlZ2BLnH952UUahma9v9qZI8CWpx4kj8ogkvAtNEVDu5Y+/JIjQXTezUtVkM3HZY
	 iIh3cjQMDaD+Q2mlYNMjVHlZ5/2Av/hytKMQ3/EDRnXmXwBdczwmtElp4lIvU3WhJ9
	 1/rJvaenrssAqKdHmiKvJb8p9ITD2PLcBh0rk38IakPdQ0Id/Lmn/HFOcuaOtBVURZ
	 nndPVKIQxIh9Q==
From: Leon Romanovsky <leon@kernel.org>
To: kotaranov@microsoft.com, snsanghvi@microsoft.com, jgg@ziepe.ca, 
 Snehal Sanghvi <snsanghvi@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201203432.136760-1-snsanghvi@linux.microsoft.com>
References: <20261201203432.136760-1-snsanghvi@linux.microsoft.com>
Subject: Re: [PATCH rdma-next v2] RDMA/mana_ib: support enhanced connection
 establishment
Message-Id: <179629630999.945352.4454814544842930492.b4-ty@b4>
Date: Thu, 03 Dec 2026 13:11:49 +0200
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


On Tue, 01 Dec 2026 12:34:32 -0800, Snehal Sanghvi wrote:
> Expose ECE when the firmware supports it. Return the firmware ECE offer
> for RC and UC QPs, and use the RNIC set-state V4 layout for every modify
> so that user ECE options reach the firmware and its current options are
> returned; 0 means no update, and option bits are interpreted by the
> firmware. Without firmware support, requests keep their legacy layout.
> 
> Preserve legacy validation and output clearing for inputs shorter than
> the original ECE request, including short zero-filled provider buffers.
> 
> [...]

Applied, thanks!

[1/1] RDMA/mana_ib: support enhanced connection establishment
      https://git.kernel.org/rdma/rdma/c/99a51b262bde80

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

