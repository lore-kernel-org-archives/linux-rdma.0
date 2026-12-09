Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785733;
	b=IrolYoWiM/8yqAm/xCmtyFJXapOtyIVzFo08+ZDIYpvy6fS3KNJRUDQ9zVh4dLD/JA60
	 XPfnJy7enn96VaJyWqPrJryVZ2NWY8eT1f+5NfZ7GlB57eYn0MBK/CqXP+GE7b7d37ZNY
	 MqZqdseFJnxYO6f65jsZcf6xN7ggns8cW5iWbcWbM8arHtNRuLqmhmbiFxKAQtifntZ8p
	 XSu/L8Ym9HchogEmpPjhedU9PyyLRP06BWCAufHv7TObXzzVl7VIqY5f2kkQHCzoUKugF
	 t+P4Cf3SBsErMHnl2gyZqoSUA9ve2Y7wgG/p1pA/loYT8tusr9hWDjiBDlFnLP8ffhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=QpizH1pTnF2IW6yuHkfJTCQCJrbvNXhHJKitQg+hRj8Lg8y+JAA3lFOgs/nmvIGFMzyw
	 sX4YUfh55KUxF3JiataunnOdeu/RmYm3WUrlKm7y4pqtVvkAlkfrTVxUw8mIRWe7wHVRN
	 CkzuARZnPpmpG9Iwdp290EAdgafSTmSWUIwPS8JKM8lzlt25vkY0E48ea/encdd/gScM4
	 bSxulp2SHeE+jrxqYYL4VXGc+aYymEO0xIIBEUbQ26jZWamnnX8Urk2HU/BziGF4yc/yn
	 v/d1d2W0Jk+FAbt/y2/iUkV4KEzMH7d28MXIDfFr0wCNDwHJcVttbmTojtIBdg2CWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4uiI0ad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6478606A33A;
	Wed,  9 Dec 2026 03:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4uiI0ad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38C951F00A13;
	Wed,  9 Dec 2026 03:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785733;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q4uiI0adoHtSTj7XzEjOH/XhNMn6Edtd2b11IOlFYufsGOpK5ZhZnJmfCB2XwLM0f
	 P9Y+0hPElTSDdztWOIxi5ikfaOWxpRQboavWwZI2WO6AbWZMIJD8l3XJPnmSbRVci2
	 YpuipwXNx4/ugnXMaWp1mE0j0VcP08IISqk36No1BIv4iX7T05LhfgS9Uqt6PK+RHI
	 QtVafHE9Z4G8yutFTL6tKze1cn9E2z4+Zf7qh38g9nx35LfE8qygdF3fV5RJc5xQaK
	 kgqkysuMzlAYXzoKB1ZMCVF0sN334X86dcQWBhh4j++a89owQSHX2FHNqKl0ORClon
	 s+4yrAhYR/s+g==
From: netdev-bot+sinfo@kernel.org
To: Jacob Moroni <jmoroni@google.com>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 jgg@ziepe.ca, leon@kernel.org, tatyana.e.nikolova@intel.com,
 emil.s.tantilov@intel.com, jay.bhat@intel.com, joshua.a.hay@intel.com,
 madhu.chittim@intel.com, mustafa.ismail@intel.com
Subject: Re: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Date: Wed, 09 Dec 2026 03:08:51 +0000
Message-ID: <179678573172.3307.6641439361327020066@kernel.org>
In-Reply-To: <20261209030522.1257086-1-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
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
