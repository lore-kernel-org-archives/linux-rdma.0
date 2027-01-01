Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786539;
	b=H4uBN6Bh54yclfQ/MynYZUQh3cIyNcNaqel3euvGsNmUhdjDg0r4ISV361enoBGcerni
	 I/tjf9Z90lcyTlCMjuDwfoIdkLBoCMWk8p02hrBL3H3Xn8qY3phiWRv1KRoiIcIkbrPmb
	 DRg3dC+URX9yHPpq2BjKQQIC+HRTGwUe3GcTiqjXZKjfF6bXcMvLr5C05/65pRkM2xZf9
	 CDOuo+I58/CZgxPDKO5jvFS4bPV9DzrgK/flHG5C5ZN0ZnTcuPQGi40g7abNRsinGZKTc
	 NY6ftYosXcNjv7Tr+aa/RthPQmzuR3QPUU/gCnlxNBbsoD0R/rThzgic++jKtANOd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=K92BBHqmxM4wASGiJY98fCHYQ/kEsg/sOuc+O4TH8Ksba6UH3u78k3auJa1tA9f7TRbJ
	 fAdtfrZBbha4/ZmNTNK1bisVGF6czvtjSU8b+CwnqHryEk5toihH2dCd4gPDEiqy1sfUS
	 tNOzelVIJBS/lkDJQ6eHkjMx2hwq7LBOq8seLpHHETwN7XgPfnuvzfLVrMYa2lIRT5yOH
	 XBngyTAMlVcxKEBGWEJ8qSSsnpzfO0UkMP9aYZLeIag/lFo9sBv0FKGVrKiw2SLhL5vy8
	 HoYgS1mHT+4GcTqzoc0VEsEqmJT35u3ikuQFQlez+NVXuqbhh9zBCcGV2Au/1woVl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAJEO2zl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A85606A31F;
	Fri,  1 Jan 2027 06:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAJEO2zl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689D61F000CA;
	Fri,  1 Jan 2027 06:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798786539;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EAJEO2zlbX1BV9g1+tuRoW1N5aab7MEYYTxZJi4+dHJLZD1svLqCk8+9H1wLeYxk0
	 BUD+rbcgZ0KTWcOahTK4T5RsOyd/RuvGYar0lgtin08Mtgxzu9gscfcaTy0iXKeFg1
	 8aZR5sgJi5TgSssTKdtMD8MCQab0M2KVc6j4Qw1NJ4DNZPgvefO4cICsNxa8/gibDJ
	 waSy3XOutVS9Oo0+vRu/iteNbXbroKpFYfJQrOCd0bUxViq6biuPJpWWFZl6bg+U63
	 z3oXpac80DjqIW2WBlvEhIhIuQ6jsr/yRQ4gUqTeJ6JqLC0zK5dgBW5XwNvhAw/QSp
	 balln+ZrKJPXQ==
From: netdev-bot+sinfo@kernel.org
To: Zay Yar Htet <zayy4699@gmail.com>
Cc: netdev@vger.kernel.org, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, gregkh@linuxfoundation.org
Subject: 
 Re: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK handling
Date: Fri, 01 Jan 2027 06:55:37 +0000
Message-ID: <179878653793.3287.685754091335599944@kernel.org>
In-Reply-To: <20270101065211.22132-1-zayy4699@gmail.com>
References: <20270101065211.22132-1-zayy4699@gmail.com>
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
