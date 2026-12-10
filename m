Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894323;
	b=hkxHL4poEzaTdG6MB/EZFWysjkXq/Moz2KH9ZgrNcnXUkDbb6tkebkUEiwky9Qjdi7/B
	 QECW6eqGzx2oN0NuxU7sbeh8zjZqDSXNBc2VEloBbnmcd7rzhumFOB4plljUkI52Sg00N
	 T2mgMOrM9CQdvo7HC+ppupju4Mj3GAO73j5mTh+UH51HJ2gcEZOeSHYhW4/P8ZirsHCSl
	 4HhnRst3bKq8xjbWv1X3d/tPD1DoB8eCUfxH+KO6jTOFRjYdkYloi68UlzbxPnXap5rZG
	 iCGTIB3pU7r0d4XD+fIG+PBJ0VH42tleY4U4AKOD9bwkkixqROy+JwXmp1BPSFjddbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894323;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JtWTi4tDvunwHy4SrzJEq4vIGtevxf9UPwV+MNP8P/U=;
	b=QpXTOqNbzOex9M/7XZ1QsJp64z9zgyMf6xZGkw9KagJW+gq40AuGlGRVNcgrJR5SXFFy
	 UPNpLuwekMPjLfnuIK/Thk6VR1yDpGAnkoRiNJ1ijQDTkDDU0bjOS4LcETb2vMCEYpqvp
	 FhjQNbNcOY8jec8Blwkln/l6dhixnhz+FO+ak6e1EUgr8JG49CugMV3Pl07IZpf+P99U2
	 VMM/pGuf5WhpbgKqxY7+n/ZCFzrLsmjWeRjvQgMBtvOP2B3GMfmAhcAyYpcVXsUV/5m3F
	 bkanMGHTtuGbGPd28WkDgajLjiumLQxcwJfm2lGrJY0gt/hC7PD+tKC3+7K2f6n4dkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k17qC2QV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670C6606A31D;
	Thu, 10 Dec 2026 09:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k17qC2QV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2181B1F00A10;
	Thu, 10 Dec 2026 09:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894323;
	bh=JtWTi4tDvunwHy4SrzJEq4vIGtevxf9UPwV+MNP8P/U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=k17qC2QVtZ0jpAR9EXqgXAc5bFhJ/KcWWOmM8OGEnRXa1a8FxURO19XswGtei98HR
	 oOffw1vfxAOeC4I7atpCceK9bLI5pFxGwJWl3Dvvy07h1j/cCPZgIt1pfbn4u3bkF9
	 ZUVe7mMfm6Y8+bhLvFIA63si7+4dNwc/zkXw8mlL0Wu4WEl+1yr6FJO5tHjlIMObZg
	 nEvke1CmMF4Wz7VfEpuKV8iJk0b/pewPE2kJo6Sm1a+2ccQdBG282dWMGBKFfAOfll
	 Fya1RyuYavKS/7Do1DbakWaSpg/4oDILZETO7ZjbYxd+6sgmQrkccqP6T/qvqwov6U
	 +mXe/1weECVMQ==
Message-ID: <3d18b632-d634-4923-8831-63c062e5c11b@kernel.org>
Date: Thu, 10 Dec 2026 10:18:35 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH 6/6] selftests: net: test who waits for a close with
 SO_LINGER
Content-Language: fr
To: Christian Brauner <brauner@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>,
 linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, Al Viro <viro@zeniv.linux.org.uk>,
 netdev@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
 <20261209-work-net-linger-v1-6-d45eef1440b2@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261209-work-net-linger-v1-6-d45eef1440b2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Christian,

On 09/12/2026 23:47, Christian Brauner wrote:
> Add tests for TCP, MPTCP and SCTP sockets that have queued more data
> than the peer takes:
> 
> - a socket that a kernel thread releases doesn't hold up other files
> - the queued data still arrives then (TCP only)
> - a linger time of zero aborts the connection, from a kernel thread too
> - close() waits for the peer (TCP only), the linger time or a signal
> - an exiting task doesn't wait
> 
> A kernel thread gets to release the socket by leaving it in a cycle of
> SCM_RIGHTS references that the AF_UNIX garbage collector has to purge.

Thank you for working on that!

(...)

> diff --git a/tools/testing/selftests/net/so_linger.c b/tools/testing/selftests/net/so_linger.c
> new file mode 100644
> index 000000000000..36f3dc1b3538
> --- /dev/null
> +++ b/tools/testing/selftests/net/so_linger.c
> @@ -0,0 +1,557 @@

(...)

> +/* MPTCP and SCTP need seconds to get the data through the small window. */

(For MPTCP, that's strange, I thought I fixed that.)

> +static bool slow_transfer(int protocol)
> +{
> +	return protocol != IPPROTO_TCP;
> +}

(...)

> +/* The data that was queued still arrives when nobody waits for the close. */
> +TEST_F(so_linger, kthread_close_data)
> +{
> +	if (slow_transfer(variant->protocol))
> +		SKIP(return, "slow transfer");

(...)

> +/* close() waits until the peer has taken the data. */
> +TEST_F(so_linger, close_waits_for_peer)
> +{
> +	pid_t pid;
> +	int done;
> +
> +	if (slow_transfer(variant->protocol))
> +		SKIP(return, "slow transfer");

FYI, the Netdev CI rejects new tests introducing new SKIP: this "skip"
status is usually used when the kernel doesn't support a feature or a
(new) dependence is missing. When validating net-next, the CIs should
have all required dependences, and testing a kernel supporting all
required features.

Is it possible not to use "SKIP" here (nor printing "SKIP"), please?

Maybe printing something like: "Not tested, too slow"

Cheers,
Matt
