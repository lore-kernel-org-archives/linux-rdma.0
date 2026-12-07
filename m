Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656966;
	b=zdJgvIDhjlOUyaCtcvELWXxEFB5g0UdrD3myWFyyHgAlwGHi4yrUukFAphKbRfl72cqA
	 lMBB4FLpBGsy7LRqjnNsGi8FkKerGVKwC4BPhvgXzB8zSG8gKFjnQePTaUi0wne0GNGAU
	 mYT5Zq2msg7JFGDFcZYulfE9LRR1xT30fY3vXzUjDOsdfNopAysr5NRSBOPuSCJigwEQt
	 x2tb0hYRDA5ija+0ITRxZMrUAAFUMl1YxLNuQIYzthlH8RRNVWGa6ba5tpEpe3CL5/Y/e
	 5N9xO+ew/EkdQJVTGEPD4i1XM+swCfq1ctlad7xiTASiu3ENuTWSeRet/k28bkRagZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=43RQCysOK8U00bya1P7IB9Zpz4JY/0lkjfKgxiQ8hlyK/yl9wpIjm1OnSh6702oPPma0
	 JX7dsqnHESmSvGqygMcQ49dEHxfpMMkES3oi6s2R8wSC2Fc/6vZDTDMU7MLJOM6DAmCPU
	 ivhOapdKcV3tXYM8sr0nbcm8NJMZPOeE9vt1bhXR/GKvFvbklPml65hWZkGhGasPCvPdV
	 6mkVqclcc7juuXo3FEuwFQQi+svlmaK+lu7RGRSy0Tz1RTmf1RjP7tKfOHqyUPUgB2wGN
	 +xPfQRv6d5TQFwZtVTEuaW9GutprBftw+BxUBwDSynsIkHbDeLQ31taMr+HTo6aKsyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLklOfJR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C092C606A69C;
	Mon,  7 Dec 2026 15:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLklOfJR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96771F0093B;
	Mon,  7 Dec 2026 15:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656966;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLklOfJRGWGsJW+UgICxTlbYexM82mRu3I8DZV7GSjGvjKL8tF99Y44Hc89lIZ5GO
	 YRFUl3MB+E5Achla2K0emOP2IRoUsyPsZ1UxfobqnjHdaG2fVC5Rxz3Yx1MHqHjs4D
	 ijG+bia+A9RqTuYj2y8kqfu2vFR5qH+BfeNOZH8icdN2m9RvbRiOsUZwchvyoUSFYC
	 AfrTaooqxHNxaUdF8vH26YpHeJtj2omkzT2C9tApHgtSNcYUHS5DgG7jSRTA00LNOT
	 ma7WPKVf6kgx9wJUvO5nakwfdO10VukqQQHQR6IaWCM2W06VFl0zfFwHP7DaUaYyWm
	 CrAPMsyR5aWnw==
From: netdev-bot+sinfo@kernel.org
To: Wei Hu <weh@linux.microsoft.com>
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@google.com,
 andrew+netdev@lunn.ch, jgg@ziepe.ca, leon@kernel.org, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, ernis@linux.microsoft.com, stephen@networkplumber.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 gargaditya@linux.microsoft.com, kees+treewide@kernel.org, kees@kernel.org,
 mawasthi@linux.microsoft.com, weh@microsoft.com, edumazet@kernel.org
Subject: Re: [PATCH net-next v14 0/5] net: mana: concurrent HWC requests
Date: Mon, 07 Dec 2026 15:22:44 +0000
Message-ID: <179665696450.3307.3341771101705916536@kernel.org>
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
