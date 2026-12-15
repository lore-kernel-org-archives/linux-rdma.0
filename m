Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348034;
	b=D2sOVAGEDlS+rcEHZd1sKEay0CiraGB9BO4pJtXa877KY/qPiV1HRRA/N6cC6TI/ZS4B
	 mXZqY8dQ4zqBCD0dRe4VM1aAmGmhHlp0RIkzUNvIHsLgcMpGuhOHn1Li+fU9cA6U/mW7a
	 dH/47ug+/F9o6Rmkf0Hf2XCz+YSx//kLq6S/PgHQsB9Rm/hZlzvzRWerLs6h6n3iKa3V2
	 +WlJ/aN4FB/052xbVsTRZLbIfHHssE+uyATUzjEiZGMKNRfOAq+EEyBJUyvlZWBr62hga
	 n97Q6GDCxG9CsuXavWLHcVtuPnvyssvw5yR3GQRW4kn0IM2okQTCrIMmHKQyhOFGdNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348034;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=u5AO5hHCMCQEkTBnU1NCyvVvk1K92rlWcSjH3CUc0h0=;
	b=WTiqbFWlNuHxilFtls3RiliynoIyCZVFZiEqBwDtIcu0N+gL4FpEgPznCnJ45UaYSD6x
	 ZhslivpFrNrL+h4SZRbmHJqllvRJLJCWLMRWRVZY/mKnOttxy679tEVt+go/d2XyrhQSm
	 7klBLdvC+JL/2nFbJivNAjT25rUX+lWPYvKp9mtMB05zvTNl7HRleIKuJWrpxZQWa6AL3
	 cXvnDieaUvzonDv40bm9dHKvYVMDjTMfjWg7qvxhgzsGCrxUSu311Dni8MG0aHqVNeGpq
	 AltzmWIKVxqnJ4oaK4EH7zKWyiyPpN2stwscg0aZB5OsaRNxs5jcRt6Z4pLqRAH2I/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2WafJq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2802606A321
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 15:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2WafJq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0755E1F00936;
	Tue, 15 Dec 2026 15:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348034;
	bh=u5AO5hHCMCQEkTBnU1NCyvVvk1K92rlWcSjH3CUc0h0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b2WafJq59JbF4DlMFMdOPyvK7/kKp164Qp2b71RXPZVmtMvt361tgEEimUIhEn3NT
	 9DBbD8dIHqbkQPlrLxnHAA3+8KVKCgctuWEtr48dZoMc9cqZuuB0MAanAdDITcZaQi
	 vuB4VDIBgOh2ub2aGD4Qtn4MoYYS2ODUluljTys0VLsvpg/eiKWj0w7PWD61rtzIpE
	 cygbIz3YiKi2HY9zssGIIqvWzoycRFqDlG0mfqroroWPBYsrnzfbAMdV5e84oDQcUQ
	 EIei7yjGla+0/dt8XmHr2/vLL1urZz7/HIQRxHHlJkpWEa/bzhG05NdG1J+h5597uz
	 WhAjSOULaul8A==
From: Leon Romanovsky <leon@kernel.org>
To: linux-rdma@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>, 
 Michael Margolin <mrgolin@amazon.com>
Cc: sleybo@amazon.com, matua@amazon.com, gal.pressman@linux.dev
In-Reply-To: <20261208163818.18476-1-mrgolin@amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
Subject: Re: [PATCH for-next 0/7] RDMA: Introduce Completion Actions
Message-Id: <179734803097.95998.10620402730621809307.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:20:30 +0200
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


On Tue, 08 Dec 2026 16:38:11 +0000, Michael Margolin wrote:
> Completion counters let the device count completions on the QPs a
> counter is attached to. This series turns them into one type of a more
> general object, a completion action: something the device does when a
> completion triggers it. A counter increment is one such action. The
> existing counter ABI keeps working, since counters are now created as
> an action type on the same uverbs object.
> 
> [...]

Applied, thanks!

[1/7] RDMA/core: Rename Completion Counters object to Completion Actions
      https://git.kernel.org/rdma/rdma/c/f5d288b8d6972f
[2/7] RDMA/core: Allow work requests to trigger Completion Actions
      https://git.kernel.org/rdma/rdma/c/cf1d44163779b8
[3/7] RDMA/core: Add memory Completion Actions
      https://git.kernel.org/rdma/rdma/c/c143e4d450cc37
[4/7] RDMA/core: Add memory Completion Actions to resource tracking
      https://git.kernel.org/rdma/rdma/c/3d53640f336334
[5/7] RDMA/efa: Update device interface
      https://git.kernel.org/rdma/rdma/c/0ac91675b80f90
[6/7] RDMA/efa: Report the admin RESOURCE_BUSY status as EBUSY
      https://git.kernel.org/rdma/rdma/c/e4f284bb5d053a
[7/7] RDMA/efa: Add memory Completion Actions support
      https://git.kernel.org/rdma/rdma/c/f74a118bf62fec

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

