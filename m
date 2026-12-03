Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277569;
	b=YUmcXkIN45fo+Ffff821ev00hOhvwC1Dmqha6dWTnQ/m9YvVVqALBnFjaBIoybcFDu1G
	 OCbg6Au74AcLknw1FJ1ka3xf0BbwdzoqnLKxeCm+2AzINEGdajaXukiii/u3AknWxxQQv
	 SqJPxqwBML1xXgHijigo6TAbLCNoG9qnq4KHF3F7C706ljkooVtMkQu7UXt9/mOwKrikz
	 TNbRO2Iwe8Oo+5U3oMGtt4qNO02zxxLfgpTuBdBKug71nsehp+NeQU1EUktzKNlvyQ5dJ
	 2ziMMr1vBbw0SlMZyrqns1zCu64FXe/6J+ootc/RYbTypUr93lcLc+wwqZ+qrFRvmbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=QjV3+woRejZ1Ue3nlmWtTaHcjULPFPcJJfpajt/ELDDI8CeM2yZwUxgkyRkb2IQFsYPB
	 zAgQt+TAg0iSGED6+xmW7IZG+S2YIVJ7otOwNCc7ybvHZ3pqWL1Wvv+Yb4ztg1L1lKGSe
	 F1+cJvXhBv/FgZ9QDYHe/63eFWQvL4La+DwGCUgcsztwE+/++Hdm+duFta8pPZmhVTRNo
	 ZPGtptqjv94N8CFbeShpBKnBF5OsQlyuMh2ZJ8rgIp05dORLegBYHn/bSEq1qBStu/nIO
	 9jiAh92FWCPcPRHEckBjou4+/xUFShWvMwL1YRhcmFsdsmkFc2hLZp8y7l8/4iB97DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6XUPRFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC1F606A322;
	Thu,  3 Dec 2026 05:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6XUPRFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AD691F000C1;
	Thu,  3 Dec 2026 05:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796277568;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U6XUPRFjFS7z1mb+z0e6elOzboCgE6AmwG3XnJPpm/SbFrS4Fa+voQDqoekYiPce1
	 0EzbFjYjIXF5FHDWYa3mK1yzqQWnErNMJTKjcSMo0vXR6P0Y6iKo0xBSiL61IKDy+M
	 smHLywNeel9Uuf6q2lpdIbWs3ZNTgeDmi2XByj7b57QEMUcx8ZPoPWtbQn+tOiBgKh
	 dGvLUStKID8iPLRGX9odjFzCMhO1swufMJO7C9xrqfjCtDCKzka/ZyR9r4Gud7VM7R
	 AJjxkfwAnDvX3HQ9okPfeQM5c1YN5P03kbjREtDGEdHTF5rnUv2TwqtBX3WAYmty4H
	 bMg2Ky9+baPTw==
From: netdev-bot+sinfo@kernel.org
To: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Alexandra Winter <wintera@linux.ibm.com>,
 Dust Li <dust.li@linux.alibaba.com>, Paolo Abeni <pabeni@redhat.com>,
 "David S. Miller" <davem@davemloft.net>,
 "D. Wythe" <alibuda@linux.alibaba.com>,
 Sidraya Jayagond <sidraya@linux.ibm.com>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Mahanta Jambigi <mjambigi@linux.ibm.com>,
 linux-rdma@vger.kernel.org, Tony Lu <tonylu@linux.alibaba.com>,
 Hidayath Khan <hidayath@linux.ibm.com>, Julian Ruess <julianr@linux.ibm.com>,
 linux-s390@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>,
 linux-kernel@vger.kernel.org, Wenjia Zhang <wenjia@linux.ibm.com>,
 netdev@vger.kernel.org, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v4] dibs: loopback: reset the client id when the owner
 unregisters a DMB
Date: Thu, 03 Dec 2026 05:59:26 +0000
Message-ID: <179627756675.3305.9685694831542580311@kernel.org>
In-Reply-To: <20261203-b4-disp-b330a4df-v4-1-bafca73822d0@proton.me>
References: <20261203-b4-disp-b330a4df-v4-1-bafca73822d0@proton.me>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
