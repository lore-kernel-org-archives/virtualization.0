Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782897;
	b=1BoTtPvnFhrN1fxaaSGyrIn9HiJeTySn8zX6k2dY0Qgg+lb/h2cW/4NBgFGw74TythSC
	 S9EV+LVxH366wtrcPYfSzl7MUQdTHWYiaPO5kTXqO5DFyxifX+r7zChyjT96uQwABbdcv
	 hlzlOanMv2htfmr+kKS9BTrN8/Q4uvKqQLwE49SfannGCqRe6YUTDlRl7hyswSSavZugt
	 EISZEnljYjVJ2GrXF3UBW8YJ6BM7Qd0WWJ0vnI/pVxueIquiRH99qmS+EcO2Wyy8M6IzT
	 pwMl1lggt1WRi6o/47+8LfLhL2xUqmUWe1lgYhDrlvjCUC5Orc89VUMVouTVsJqsu7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782897;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MJqvaJM0x0/PaiIm2n3dYRARmgPrKgtA5VOM+nVtgIE=;
	b=Amu69XX+pbSo0qRGYm+4IAhrY71m9KQkTKsJHQweUzGSi89/o0oS0DQk1pYcFeNQeuVc
	 aZ72tciDJgys2Z4LT5HP3XjcF3EOVW7dwh7nWozWvAL05YEK+ckC4rq1nuSA6sk906TK6
	 Cy9fG7RQVNdNL+MgA0+lE/R3JaOlFW1PgoY+3wPfywHYDSpe+IjwLravwAEqFtCshVFob
	 Wj3vGklaPJq5FSdH5phzMCIouuVyjzfy9Ld9NnzRMCoOT8At3lkUN4sUl9lr+YBuP02Je
	 1JOxWlmX9bcozf2LmtXewTr/tJWhZShxjqCUR7Mn16QwytakiQ0CeYoBfU6htIdVhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+ZfHKcF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E160606A31D;
	Wed,  9 Dec 2026 02:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+ZfHKcF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A24E1F0092B;
	Wed,  9 Dec 2026 02:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782897;
	bh=MJqvaJM0x0/PaiIm2n3dYRARmgPrKgtA5VOM+nVtgIE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F+ZfHKcFWq070Ovj4/nho7s4vybt+MFFBNR3m1hMPSViGa5SlgMdYVXrZoHKoPHPB
	 Zv2VqyplJUP7Hz6/gfKc8oVljvWlkmEzml1ISdQi2TiMCbVaKs2ixJca2CtLmGfERX
	 52DbOYSPhdMk1ItgUTeyZZsnbluDRTjvmuu+v1YCN8QYLkQf1yIsZ1NFQ7kVqZlups
	 WhQEahKauxSu4ZRCDmkAMsCK5QslSTY5itlQ2BoQPFaP9AM+nF2bFO7lYF01gSXHVd
	 hEyHAHDPEeUU3DKoSavJ30Ev39ET7XY458zFK3lpv7Mk3dtivgpsEZ31TCR1qWqlYi
	 rOLYjcXHo0VFA==
Subject: Re: [PATCH net-next 2/3] selftests/vsock: use virtme-ng's ssh server
 on virtme-ng >= 1.41
From: netdev-bot+sashiko@kernel.org
To: bobbyeshleman@meta.com
Cc: sgarzare@redhat.com, shuah@kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com
Date: Wed, 09 Dec 2026 02:21:35 +0000
Message-ID: <179678289576.3148.12603756712028540705@kernel.org>
In-Reply-To: <20261207-vsock-vmtest-vng-v1-2-8eea9c753c97@meta.com>
References: <20261207-vsock-vmtest-vng-v1-2-8eea9c753c97@meta.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] vm_start() now runs the real VM launch as `HOME="${vng_home}"
  ${ns_exec} vng --run ...` (line 528).
- [Medium] The new use_vng_ssh() gate (`!
- [Low] The commit message says only that the script now uses "--ssh
  --ssh-tcp" and a separate slirp network on vng >= 1.41.
- [Low] The patch fixes a user-visible breakage: with virtme-ng >= 1.41,
  no sshd starts in the guest and every VM-based vsock selftest times…

--

selftests/vsock: use virtme-ng's ssh server on virtme-ng >= 1.41

With virtme-ng 1.41 or later, vmtest.sh now uses virtme-ng's own
"--ssh --ssh-tcp" support, because 1.41 changed the private virtme_ssh_*
cmdline variables the script relied on. On that path the vsock_test
control port gets its own slirp netdev. Older virtme-ng versions keep the
existing manual netdev and cmdline setup.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index 46232c883f439..ecc1206608615 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -29,12 +29,8 @@ readonly WAIT_QEMU=5
>  readonly PIDFILE_TEMPLATE=/tmp/vsock_vmtest_XXXX.pid
>  declare -A PIDFILES
>  
> -# virtme-ng offers a netdev for ssh when using "--ssh", but we also need a
> -# control port forwarded for vsock_test.  Because virtme-ng doesn't support
> -# adding an additional port to forward to the device created from "--ssh" and
> -# virtme-init mistakenly sets identical IPs to the ssh device and additional
> -# devices, we instead opt out of using --ssh, add the device manually, and also
> -# add the kernel cmdline options that virtme-init uses to setup the interface.
> +# virtme-ng < 1.41 only: "--ssh" cannot coexist with the vsock_test port
> +# forward (see use_vng_ssh()), so set up the netdev and ssh cmdline by hand.
>  readonly QEMU_TEST_PORT_FWD="hostfwd=tcp::${TEST_HOST_PORT}-:${TEST_GUEST_PORT}"
>  readonly QEMU_SSH_PORT_FWD="hostfwd=tcp::${SSH_HOST_PORT}-:${SSH_GUEST_PORT}"
>  readonly KERNEL_CMDLINE="\

[Severity: Low]
This fixes a user-visible selftest breakage. Should it carry a Fixes: tag?

The manual ssh setup in KERNEL_CMDLINE and the hand-built hostfwd netdev
both come from the original vmtest.sh. That cmdline setup is:

	virtme.ssh virtme_ssh_channel=tcp virtme_ssh_user=$USER \

The commit that added them is:

Fixes: a4a65c6fe08b ("selftests/vsock: add initial vmtest.sh for vsock")

Without a Fixes: or stable tag, stable trees that ship vmtest.sh will not
pick this up. On hosts with virtme-ng >= 1.41 the selftest there will keep
timing out.

A backport would also need the vng_version() helper from earlier in this
series.

[ ... ]

> @@ -350,6 +346,14 @@ vng_version() {
>  	vng --version | awk '{print $2}'
>  }
>  
> +# Before virtme-ng 1.41, "--ssh" added a netdev that virtme-init gave the same
> +# IP as the vsock_test netdev.  1.41 attaches the ssh forward to the "--network
> +# user" netdev instead, and changes the virtme_ssh_* cmdline that the manual
> +# setup uses.  See https://github.com/arighi/virtme-ng/pull/441.
> +use_vng_ssh() {
> +	! version_lt "$(vng_version)" "1.41"
> +}

[Severity: Medium]
Can this check pick the wrong ssh setup when the virtme-ng version string
has a suffix?

version_lt() splits only on '.' and compares the fields with -lt inside
[[ ]]:

version_lt() {
	local -a a=(${1//./ })
	local -a b=(${2//./ })
	...
	elif [[ "${a[1]}" -lt "${b[1]}" ]]; then
		return 0
	fi

Inside [[ ]], bash evaluates those operands as arithmetic expressions.

Take a git build that reports something like 1.40+5.gabcdef. Here a[1] is
"40+5", which evaluates to 45. use_vng_ssh() then returns true, and the
"--network user --ssh --ssh-tcp" path is used even on a build that does
not have virtme-ng PR 441.

The reverse also happens. A minor field such as "41-3-gabc" evaluates to
38, so a 1.41-based build goes down the legacy virtme_ssh_* cmdline path.

Either way the guest has no reachable sshd, and vm_wait_for_ssh() times
out.

The setsid check in vng_dry_run() already uses this parsing, but a wrong
answer there did no harm. Here it picks the whole netdev and ssh setup.
The follow-up commit "selftests/vsock: use virtme-ng's ssh client on
virtme-ng >= 1.41" also routes vm_ssh() and setup_home() through
use_vng_ssh().

Would comparing only the leading digits of each field avoid this?

[ ... ]

> @@ -476,9 +486,27 @@ vm_start() {
>  		logfile=/dev/stdout
>  	fi
>  
> +	if use_vng_ssh; then
> +		# Let virtme-ng set up ssh and its 10.0.2.0/24 netdev, and give
> +		# the vsock_test control port a separate slirp network.
> +		vng_home="${TEST_HOME}"
> +		vng_opts=(--network user --ssh "${SSH_HOST_PORT}" --ssh-tcp
> +			  --rwdir="${TEST_HOME}")
> +
> +		netdev="user,id=test,net=${test_net}"
> +		netdev+=",host=${test_net_host},dhcpstart=${test_net_guest}"
> +		netdev+=",hostfwd=tcp:127.0.0.1:${TEST_HOST_PORT}"
> +		netdev+="-${test_net_guest}:${TEST_GUEST_PORT}"

[Severity: Low]
This isn't a bug, but the commit message only describes switching to
"--ssh --ssh-tcp" and giving the control port its own slirp network.
Three other behaviour changes in this block are not mentioned in the
commit message or in a comment:

  - vng now runs with HOME set to TEST_HOME. This changes which vng
    config, caches and Python user site vng uses.
  - --rwdir="${TEST_HOME}" is added.
  - The vsock_test control port forward now listens only on 127.0.0.1.
    QEMU_TEST_PORT_FWD (hostfwd=tcp::${TEST_HOST_PORT}-:...) listened
    on all addresses.

The HOME override looks like it is there so that virtme-init installs
TEST_HOME/.ssh/id_*.pub into the guest. The follow-up "use virtme-ng's ssh
client" commit suggests this, but this patch does not say so.

In-tree callers connect to 127.0.0.1, so the loopback-only forward does
not break anything today.

Could the commit message or a comment explain why these changes are
needed?

> +	else
> +		vng_home="${HOME}"
> +		vng_opts=(--append "${KERNEL_CMDLINE}")
> +		netdev="user,id=test,${QEMU_TEST_PORT_FWD}"
> +		netdev+=",${QEMU_SSH_PORT_FWD}"
> +	fi

[ ... ]

> @@ -497,7 +525,7 @@ vm_start() {
>  		ns_exec="ip netns exec ${ns}"
>  	fi
>  
> -	${ns_exec} vng \
> +	HOME="${vng_home}" ${ns_exec} vng \
>  		--run \

[Severity: Medium]
The real vng launch now runs under a different HOME than the checks just
before it. Can that make the VM start fail on some hosts?

On virtme-ng >= 1.41, vng_home is the new mktemp TEST_HOME, which holds
only .ssh and vsock_test. Two sets of checks still run with the caller's
HOME:

  - vng_version(), called from check_vng() and use_vng_ssh()
  - the kernel detection in vng_dry_run():

vng_dry_run() {
	...
	if version_lt "$(vng_version)" "1.41"; then
		setsid -w vng --run "$@" --dry-run &>/dev/null
	else
		vng --run "$@" --dry-run &>/dev/null
	fi
}

Python works out the per-user site-packages directory
(~/.local/lib/pythonX.Y/site-packages) from HOME, and vng reads
~/.config/virtme-ng from HOME.

Suppose virtme-ng was installed with pip install --user. vng is still
found through PATH, so the version check and the dry run pass. The real
vng --run, with HOME=/tmp/vmtest_home_XXXX, cannot import its package and
exits at once.

The output goes to /dev/null unless VERBOSE is set. The user would see a
missing pidfile or a guest ssh timeout, which is the same symptom this
patch is fixing.

The same split applies to defaults in ~/.config/virtme-ng/virtme-ng.conf:
the dry run applies them and the real run does not.

The follow-up commit "selftests/vsock: use virtme-ng's ssh client on
virtme-ng >= 1.41" uses the same HOME="${TEST_HOME}" pattern in vm_ssh(),
so the mismatch is still there at the end of the series.

There is also a smaller change on the legacy (< 1.41) path, which now
passes HOME="${HOME}" explicitly. If HOME is unset in the caller's
environment, does vng now get HOME=""? Python's expanduser() would then
turn ~ into "" instead of looking up the passwd entry.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-vsock-vmtest-vng-v1-0-8eea9c753c97%40meta.com
