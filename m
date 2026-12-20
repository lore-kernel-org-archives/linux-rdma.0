Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765044;
	b=4AN6kAdi3Y+twpU5rqjPZ591QEwAMbgaVYzNWvhbgHXNbPJD5Eg6H9PxUE1Cmk7hwckr
	 zX23/CCWWKHUQ1f0GPLXQiRMRnUyoR07aiF7oDSRENUu1KMO68AalzmXQx2c6Xp9LuMWB
	 AExSLlx9Nm55Mk2ExJahYAw1RMeJPqX/dVt46MSbcr2U/gwbWX/r9x4vo/ZivhoRhgqvj
	 hOFXr0+VyAJBg6AfBzwkUiKAokeqWLDTpeoEP7bvW1IXhekmCqK2gS+CLLtVSnnQPLoyu
	 NIlP/4R54Xxj9ZQ1CYlCo0Kzs1FmjiHD6ffqLrqU+QCDsqiVyegmeawidUmJoP7hqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hGAD165bdr4SeambRKsT8eFP0K56xfUIEFk/hEnWQkQ=;
	b=DpQw7N9DlOgGfRXfx+fkpZZ6vNjTK+zI/zDnFZQo9WYaowxFh31dKb59IlHs7TpDeo6V
	 5+o+6755t0mINU0eNDD1qgPvQyaUQhrDs/AzM74zgek63dE9IV73DuX+C9lCM2IFIfaOE
	 Vf1yWof/dSwD4fEGTtpjAtVlvOY1BKTa8euNSVdm+0kKItxW24a0f6cORYaJOtYn5tm5Q
	 tENMEycmmtG+t5qTTHYxGglfhtnQSv5Qg1MKcfZ0Rt5044BdX8kdR4ssn5nr6AvQynFXN
	 De5SVRMDCmC9Yb2t3xDWHpwukXuQVzDOBPHqHN2ILhtvixTrwWSFWRGl8V1MLlUhbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbVSWnMJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AF7606A33F
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbVSWnMJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D18C1F000DB;
	Sun, 20 Dec 2026 11:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765044;
	bh=hGAD165bdr4SeambRKsT8eFP0K56xfUIEFk/hEnWQkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WbVSWnMJsOo61E7uCApSKUhCSwS4es79mmQLjBUkhnQAfRTwP17dz+1DM8UPVAZ65
	 lUjS9AZ3JzEePZ/KBZFAXb5XjQJwxEkphkX7M/46WqWduwg1knPcIreO5RQ1/bwCKz
	 jcSs3l6Fft/eWPvrVrHz+84AINPx9NOrRTXpwaToHYVGDiCslaejbNm4oHETZmy2Yx
	 /aLDEoS/X/j/PaWygNCj0Z2loWeYYMbxs5XRnzwQ9uAbxgPeyPwHkYfjFGAbWdrtqO
	 DgeqQ+55LnTnus4fYqtrNOIX5uBwSqCU7cGmExmNWK+9wwOhsGXuSctpBbnSxAMFex
	 WDRqKJbxNNv8g==
Message-ID: <sashiko-outbox-280286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 3/3] selftests: rdma: check rxe device netns
 in rping test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <75ea27704af33c1aa0a5d74d25dd6c901bde881a.1797764032.git.geliang@kernel.org>
References: <cover.1797764032.git.geliang@kernel.org>
 <75ea27704af33c1aa0a5d74d25dd6c901bde881a.1797764032.git.geliang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:10:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] selftests: rdma: exclusive netns switch skips on EBUSY and drops
  shared test
- [Low] selftests: rdma: cleanup() restores netns mode without
  MODE_CHANGED guard
- [Low] selftests: rdma: cleanup() silently ignores RDMA netns mode
  restore failure
- [Low] selftests: rdma: cleanup() does not kill or wait for rping
  server before del
--

commit 4b42c9183c41c790fb8cf66ca0650f0e0971b967
Author: Geliang Tang <geliang@kernel.org>

selftests: rdma: check rxe device netns in rping test

This commit switches the RDMA netns mode to exclusive before creating rxe
links in rxe_rping_between_netns.sh, verifies rxe0 visibility across
namespaces, and restores the previous netns mode during cleanup.

> diff --git a/tools/testing/selftests/rdma/rxe_rping_between_netns.sh b/to=
ols/testing/selftests/rdma/rxe_rping_between_netns.sh
> index e7554fbb8951a..f0d95fd5be1bd 100755
> --- a/tools/testing/selftests/rdma/rxe_rping_between_netns.sh
> +++ b/tools/testing/selftests/rdma/rxe_rping_between_netns.sh
> @@ -19,6 +19,12 @@ cleanup() {
>      ip netns exec "$NS" rdma link del rxe0 2>/dev/null
>      ip link delete "$VETH_B" 2>/dev/null
>      ip netns del "$NS" 2>/dev/null

[Severity: Low]
Does cleanup() need to kill and wait for RPING_PID before deleting $NS and
restoring the RDMA netns mode?

The background rping server runs inside $NS, and the script only signals
it near the end without waiting for it to exit.  If the script is
interrupted early or the server is still exiting, it pins struct net so
rdma_dev_exit_net() cannot remove $NS from rdma_nets.

That causes the restore loop below to fail with -EBUSY, leaving the host
in exclusive mode, and races with modprobe -r rdma_rxe.

> +    if [ -n "$OLD_MODE" ]; then

[Severity: Low]
Should this restore loop be gated on a MODE_CHANGED flag instead of
checking $OLD_MODE?

OLD_MODE is set before attempting rdma system set netns exclusive and is
not initialized before installing the trap.  When the switch fails (or
OLD_MODE is inherited from the environment), cleanup() still runs the
5-second retry loop and writes the global mode without having changed it.

Sibling test tools/testing/selftests/rdma/rxe_netns_names.sh avoids this
by setting MODE_CHANGED=3D1 only after the switch succeeds.

> +        for _ in $(seq 1 50); do
> +            rdma system set netns "$OLD_MODE" >/dev/null 2>&1 && break
> +            sleep 0.1
> +        done
> +    fi

[Severity: Low]
Should cleanup() warn on stderr if all 50 restore retries fail?

Because stdout and stderr are redirected to /dev/null and exhaustion is
not checked, a persistent -EBUSY silently leaves the host in exclusive
RDMA netns mode while the script exits 0.  Sibling test rxe_netns_names.sh
emits a warning on stderr when restoring the mode fails.

[ ... ]

> @@ -36,6 +42,16 @@ fi
> =20
>  modprobe rdma_rxe || { echo "Failed to load rdma_rxe"; exit 1; }
> =20
> +OLD_MODE=3D$(rdma system show 2>/dev/null | sed -n 's/.*netns \([^ ]*\).=
*/\1/p')
> +if [ -z "$OLD_MODE" ]; then
> +    echo "SKIP: cannot read RDMA netns mode" >&2
> +    exit $KSFT_SKIP
> +fi
> +if ! rdma system set netns exclusive >/dev/null 2>&1; then
> +    echo "SKIP: rdma netns exclusive not supported" >&2
> +    exit $KSFT_SKIP
> +fi

[Severity: Low]
Will this skip the entire rping test with a misleading "not supported"
message whenever any other network namespace exists on the host?

rdma_dev_init_net() registers every non-init netns in rdma_nets, so
rdma_compatdev_set() returns -EBUSY on hosts running containers or systemd
PrivateNetwork=3Dyes services.  Discarding stderr misreports -EBUSY as
unsupported and drops cross-netns rping coverage in default shared mode.

Distinguishing -EBUSY from unsupported mode (for example, skipping only
the exclusive-mode visibility check when busy) would preserve cross-netns
rping coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797764032.gi=
t.geliang@kernel.org?part=3D3
