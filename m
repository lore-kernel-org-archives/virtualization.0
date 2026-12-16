Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456209;
	b=BLBu1p6DkLbKanHPmwGT885ResRdvcLRUpmwirNCmQXfCJrUa0Lak2WmHL0ulBFcezRl
	 VIJ9TVv0W58no9mlnTY5x1c73TaBUreH1ETxRDEO7DM6R1GtX9MGAg9kQE2RfguxS02/g
	 jJZ6sV1SBJeO4x2a3px2Q2uEjA2zRsYnRTxuVHN4iCFO3sMNiSsodKkZreojI5Mdcs4mp
	 c2KhhIVWgUYpaBfLh2OneYSquUqK4qbQfgdd0B95QtR+C+4HT60yzzN39RDCnjCVqFreO
	 HYuuhDkMw+SauDvQioSAS/JwU2jbw5MPd4dkZcE/Je3pYkYTUckUnbuKqgmxN1+w3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456209;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wwFY4S8nReXDGnbeHGhXWKg+hjB9qrgWomNs/5sLulM=;
	b=TCMeKnRASQ4Fl4lrKOKzG2nkuUiSCWA3Z5ITddWKa9J5Je9Z/WJFUjucT6YfKn23XorF
	 S/LuvpnHRCH+9rmsYYbKQ8eIJeFHlJfzJlj6hetn2+z22HmRlb5M9DIte6K3bR1d6XIcs
	 yjVET9qfrh3VdHkMfwJiWoFBFq8k5hbQp1vvs0xh+F2ujdIkwO/GUFaWbjEIFvvQGe79+
	 gaUFUNsdhalkfmEhWxeHhwbjpw9SmkOjHYOoBs9Retr0Cyw4R47rCT1OXBRwHpUGcoVJB
	 IS6YCH2C6cjb+2pD/qeMHIyMV7SBdzcIGs0R93XsG6wmayNJGNCZizeq4CGm53f+qig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLuTP5BI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888CD606A32E;
	Wed, 16 Dec 2026 21:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLuTP5BI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80C01F01565;
	Wed, 16 Dec 2026 21:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456209;
	bh=wwFY4S8nReXDGnbeHGhXWKg+hjB9qrgWomNs/5sLulM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jLuTP5BIiefM0/j7F+VHztwz1vdHwBKHZjXSyHBSaXON532DT/32V1nLPU2YomoGx
	 B/PAJG5sqMvvEeOC6Pi+NDrc65juu99HVMeLE6ep9qALb8oMV55rhvsq8/OzZXywfJ
	 ANVXImJoQBL1NI5MyYhy5UEbKRzUWKKhMGNi8YOYa2TZsuUrNsWt9vs+bwScVaSm7L
	 I6xgm7V5uwlc+vhlndRSlnsZ6RQFP2yA8KWJfjSN4YmuVvvdJtNIgQ/OMr6+oSBDDc
	 7pgCcCg7nKltjCg4aGI/clpcahLZ3HzFACQuZnnPKF0sV3E6ZcTmRFEpp2+f86yUiJ
	 v4n68US5+Brdg==
Subject: Re: [PATCH net-next v9 6/7] selftests/vsock: test the guest vsock
 device network namespace
From: netdev-bot+sashiko@kernel.org
To: bobbyeshleman@meta.com
Cc: sgarzare@redhat.com, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, stefanha@redhat.com, mst@redhat.com,
 jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 shuah@kernel.org, rdunlap@infradead.org, donald.hunter@gmail.com,
 edumazet@kernel.org, georgezhang@vmware.com, acking@vmware.com,
 dtor@vmware.com, willemb@google.com, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, kvm@vger.kernel.org,
 linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com,
 bobbyeshleman@gmail.com
Date: Wed, 16 Dec 2026 21:23:27 +0000
Message-ID: <179745620753.3136.9471412025637226038@kernel.org>
In-Reply-To: <20261214-vsock-guest-ns-v9-6-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-6-6b4dce2b822a@meta.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Refactoring vm_wait_for_listener() into
  vm_ns_wait_for_listener() makes the guest login shell run bash-only…
- [Low] setup_home() in tools/testing/selftests/vsock/vmtest.sh adds
  `chmod -R a+rX ${TEST_HOME}/ynl` and `chmod 755 ${TEST_HOME}`.
- [Low] Three new negative checks reduce to "the host did not receive the
  string TEST": test_ns_guest_local_connect_to_host_fails,…
- [Low] vm_reset_g2h() runs `vm_ns_assign_g2h "init_ns" "" &>/dev/null`,
  and no caller checks its status, so a failed reset of the guest's…
- [Low] The ynl CLI calls that assign the device are not redirected, so
  cli.py output goes to the script's stdout, which is the KTAP result…
- [Low] vm_ns_start() writes "local" to the guest init_net's
  /proc/sys/net/vsock/child_ns_mode, which is write-once…

--

selftests/vsock: test the guest vsock device network namespace

This adds vmtest.sh tests that assign the guest vsock device to a network
namespace. They cover assigning from inside the ns and by PID, the initial
ns losing access, the device staying pinned after the ns is deleted, and
old connections losing the device. The tests drive the device through
ynl's cli.py, which is shipped via TEST_FILES and copied into the guest
under /root/ynl.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index 310dfc2a39ad5..bc5c84187648b 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh

[ ... ]

> @@ -401,6 +478,19 @@ setup_home() {
>  	mkdir -p "$(dirname "${SSH_KEY_PATH}")"
>  	ssh-keygen -t ed25519 -f "${SSH_KEY_PATH}" -N "" -q
>  	cp "${VSOCK_TEST}" "${TEST_HOME}"/vsock_test
> +
> +	mkdir -p "${TEST_HOME}"/ynl
> +	if [[ -r "${YNL_CLI}" ]]; then
> +		cp "${YNL_CLI}" "${TEST_HOME}"/ynl/
> +		cp -r "${YNL_LIB}" "${TEST_HOME}"/ynl/
> +		cp "${VSOCK_SPEC}" "${TEST_HOME}"/ynl/
> +	fi
> +
> +	# One of the tests runs the CLI as an unprivileged user, so the CLI
> +	# has to be reachable by one.
> +	chmod -R a+rX "${TEST_HOME}"/ynl
> +
> +	chmod 755 "${TEST_HOME}"
>  }

[Severity: Low]
This comment says one of the tests runs the CLI as an unprivileged user.
In this patch, though, every cli.py call goes through vm_ssh as root. Is
the comment about a later patch?

The next patch in the series, "selftests/vsock: test the netns assign
privilege checks", adds test_ns_guest_assign_g2h_netns_unpriv_user_ns_fails.
That test runs cli.py as uid 65534 via setpriv and needs these permissions
on /root and /root/ynl. With the whole series applied, the comment and the
chmods are correct.

Could the comment and the chmods move into that patch instead?

Also, 0711 on TEST_HOME would be enough for uid 65534 to reach /root/ynl.
That said, 0755 exposes nothing sensitive, since the private key stays
0600.

[ ... ]

> +# Create a local mode namespace in the VM and echo the pid holding it open.
> +vm_ns_start() {
> +	local ns=$1
> +	local initns
> +	local nspid
> +	local newns
> +	local i
> +
> +	local mode=/proc/sys/net/vsock/child_ns_mode
> +
> +	if ! vm_ssh "${ns}" -- "echo local > ${mode}" &>/dev/null; then
> +		return
> +	fi

[Severity: Low]
This isn't a bug today, but child_ns_mode is write-once. Writing a
different value later returns -EBUSY:

net/vmw_vsock/af_vsock.c:vsock_net_child_mode_string() {
    ...
		if (!vsock_net_set_child_mode(net, new_mode))
			return -EBUSY;
    ...
}

The ns_guest_* tests run in the shared VM, so the guest init_net's
child_ns_mode stays "local" for the rest of that VM's lifetime. Nothing
can restore it.

None of the current shared-VM tests create guest namespaces that expect
global mode, so nothing breaks now. Would a short comment here help anyone
who later adds a shared-VM test that expects global child namespaces?

[ ... ]

> +vm_ns_assign_g2h() {
> +	local ns=$1
> +	local nspid=$2
> +
> +	vm_ns_exec "${ns}" "${nspid}" "python3 /root/ynl/cli.py --no-schema \
> +		--spec /root/ynl/vsock.yaml --do dev-netns-set"
> +}

[Severity: Low]
Does the cli.py reply end up in the KTAP result stream here? For a --do
operation, cli.py always prints the reply:

tools/net/ynl/pyynl/cli.py:main() {
    ...
            reply = ynl.do(args.do, attrs, args.flags)
            output(reply)
    ...
}

Five tests call this as "if ! vm_ns_assign_g2h ..." without redirecting
stdout. test_ns_guest_assign_g2h_netns_by_pid_ok() also calls cli.py
directly through vm_ssh with no redirection.

The test functions run via eval without redirection, and check_result()
prints the "ok N name" lines to the same stdout. So a reply line such as
{'netns-id': 0} would land among the result lines.

vm_reset_g2h() below redirects the same call with &>/dev/null. Should the
other call sites redirect too, or send the output through log_host?

> +
> +vm_reset_g2h() {
> +	vm_ns_assign_g2h "init_ns" "" &>/dev/null
> +}

[Severity: Low]
If moving the device back to init_net fails, nobody notices: both the
status and the output are discarded, and no caller checks the return
value.

In test_ns_guest_assign_g2h_netns_pins_ns_ok() the holder is already gone
when this runs. This call is then the only thing that drops the pinned
netns.

The only realistic failures are ssh or python errors, because
vsock_g2h_net_swap() just swaps the pointer and the tracker. Each
following ns_guest_* test also reassigns the device first. A test that
depends on init_net would fail visibly rather than pass.

Would it still be worth logging a failed reset with log_host, so the
later failure is easier to diagnose?

[ ... ]

> @@ -564,17 +730,33 @@ wait_for_listener()
>  	done
>  }
>
> -vm_wait_for_listener() {
> +# Runs in the guest's initial namespace when <nspid> is empty.
> +vm_ns_wait_for_listener() {
>  	local ns=$1
> -	local port=$2
> -	local protocol=$3
> +	local nspid=$2
> +	local port=$3
> +	local protocol=$4
> +	local nsenter=
> +	local args
> +
> +	[[ -n "${nspid}" ]] && nsenter="nsenter -t ${nspid} -n"
> +	args="${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}"
>
>  	vm_ssh "${ns}" <<EOF
>  $(declare -f wait_for_listener)
> -wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}
> +export -f wait_for_listener
> +${nsenter} bash -c "wait_for_listener ${args}"
>  EOF
>  }

[Severity: Medium]
vm_ssh() runs ssh with no remote command here, so the guest root's login
shell reads this heredoc. Before this change, the heredoc held only the
declare -f body and a plain call, which a POSIX sh can run. export -f is
bash-only.

If root's login shell in the guest is dash or busybox ash, does export -f
fail and skip the wait entirely? In dash, an error in a special builtin
makes the non-interactive shell exit. Even without that, bash -c would not
see the unexported function.

wait_for_listener() always returns 0, and no caller checks the result, so
this would fail silently.

vm_wait_for_listener() now goes through this path as well. The existing
callers would also lose their guest listener synchronization, and their
connects would race the listener.

vm_ns_stop() also feeds a "for ((i = 0; ...))" loop to the same login
shell.

Would it be safer to name bash explicitly, as host_wait_for_listener()
does?

		ip netns exec "${ns}" bash <<-EOF

[ ... ]

> +# Send a string from the guest to a host listener and leave what the host
> +# received in <outfile>.
> +guest_send_to_host() {
> +	local ns=$1
> +	local nspid=$2
> +	local port=$3
> +	local outfile=$4
> +	local cmd="echo TEST | socat -u STDIN VSOCK-CONNECT:2:${port}"
> +	local pid
> +
> +	socat -u VSOCK-LISTEN:"${port}" STDOUT > "${outfile}" 2>/dev/null &
> +	pid=$!
> +	host_wait_for_listener "${ns}" "${port}" "vsock"
> +
> +	vm_ns_exec "${ns}" "${nspid}" "${cmd}" 2>/dev/null

[Severity: Low]
Can the negative tests that use this helper pass for the wrong reason?
Three checks pass as long as the host did not receive TEST:
test_ns_guest_local_connect_to_host_fails(),
test_ns_guest_assign_g2h_netns_init_ns_connect_fails() and the first half
of test_ns_guest_assign_g2h_netns_pins_ns_ok().

	if [[ "${result}" == TEST ]]; then
		return "${KSFT_FAIL}"
	fi

The listener wait carries no information here, since wait_for_listener()
always returns 0. The guest socat's stderr and exit status are also
discarded.

Several unrelated failures would leave outfile empty, the same result as
the vsock netns gating blocking the send:

  - the host socat failing to bind
  - nsenter on a stale nspid
  - a failed ssh hop

The positive tests use the same plumbing and would catch a broken setup.
The existing negative tests in this file also follow this convention.

Would checking the guest socat's exit status or error (for example
ENETUNREACH) make each negative verdict hold up on its own?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-vsock-guest-ns-v9-0-6b4dce2b822a%40meta.com
