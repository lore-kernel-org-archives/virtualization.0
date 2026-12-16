Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391442;
	b=RGXVp6ipW/wNlUiV5ZnYsGLuddEcq2lDIS2hCXhC/BKWU0OLyEXWOhsTtHFGGmzwxdPh
	 K5xReElIdVFPESr8dphz+XeEsSqIPm9KPY8q21S7hNN98fv9g1J0mg9qGAh+CK/ygYguX
	 yt1KJbGTB2MoYURn4KLQRGRNxULjSudCAXFsCsjAIHewMvqjWW5NRv14ttDulr8Z2lhlB
	 GOdn+RbdmjHbOGt/6NIkgf/iXAWcAfkY3F3qC8PjoDOaQLIHYKh84TFSV3B+4RAdEQdRl
	 0q/ljJ3gfix1cc2KUimv+OCHMS5yULG00E2yVflMS7apllHTUvVNVN9wWkzvr9g0sUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MlCdSHGG+9DWXSIWouVtp5sL+Za8EBcfpv4OSat/taM=;
	b=WvsFCCGQ6CNPY8ke0dji4SrORJ29A4BK9lrViB2y6ThfcmUU0hIu4oi/b+QevntNv4zX
	 GRtW4y/+wc/LQoK5XEmhRfw29ZdBuUFnDilZj2QIOKTsLMvlMSUwhOIfs3+Dq2UYaKxKs
	 wS3Iz0K5usBxQBR3ILgLVi6zGbvcC7yfWrzPLZh+SAzJGuKKZlP+0ubP/Ew7Rk4iZA5w6
	 fxXbbPBJp2MjCqaoMClMyl3SPAleu1jlsqTPrhBFbDiDBAgZ++l2btlvYoVAhMn9ZBLE5
	 vpQ2v2tStVWSGhH5RZhHsILdrUmXYBhPNBLgOAAvywUr5RKMTPjYyOQ3ZNsOF/hEzCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddBcBUtc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D9A606A68A;
	Wed, 16 Dec 2026 03:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddBcBUtc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7601F01562;
	Wed, 16 Dec 2026 03:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391442;
	bh=MlCdSHGG+9DWXSIWouVtp5sL+Za8EBcfpv4OSat/taM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ddBcBUtc5XlLeZRgOVO9Q0osWaHI8qyH5jNEw6xWFXNI1azeP1eYa8KtOg9aKXOQ+
	 6JGPvunM1YfZPbipuoe/nFsxxglk2K6auGo0F3W/Qiky75wlAl9dfzI2G4AfyzSIjb
	 t4i9H1mujKYZcInKuEF9hNOt+1SQYZTJA4/00vqCDqX6xR39+w3o49CsVbn4Lek7x7
	 74hb7B1qvW0nSJ8f/PdfXTNOLyo2UmLcC+EZU0X5au+C8c4vs/GRBCf+CKPPAxHXMQ
	 Zf5J+V3ySfdKDHKwUq3i5si6mcy1wJim8KSiZHKcth7BhwMxvO/3oNkBRd+lb+V2/9
	 DNNja0VCJPEbw==
Message-ID: <sashiko-outbox-271964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 6/7] selftests/vsock: test the guest vsock
 device network namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214-vsock-guest-ns-v9-6-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-6-6b4dce2b822a@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:24:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/vsock: bash-only syntax sent to remote login shell
  in vmtest.sh
- [Low] selftests/vsock: unredirected ynl cli.py output pollutes KTAP
  stdout
- [Low] selftests/vsock: missing YNL_LIB and VSOCK_SPEC checks in
  vmtest.sh
- [Low] selftests/vsock: check_ns_guest_deps() checks host instead of
  guest env
--

commit d96c88e4f6db505568b103438f04c3ee9c5057ca
Author: Bobby Eshleman <bobbyeshleman@meta.com>

selftests/vsock: test the guest vsock device network namespace

This commit adds selftests to vmtest.sh for assigning the guest vsock
device to a network namespace using ynl's cli.py, along with Makefile
rules to ship the ynl files.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/self=
tests/vsock/vmtest.sh
> index 310dfc2a39ad5..bc5c84187648b 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh

[ ... ]

> @@ -316,6 +365,34 @@ check_deps() {
>  	fi
>  }
> =20
> +check_ns_guest_deps() {
> +	local tname=3D$1
> +	local dep
> +
> +	if [[ ! "${tname}" =3D~ ^ns_guest_ ]]; then
> +		return 0
> +	fi
> +
> +	for dep in unshare python3; do
> +		if [[ ! -x $(command -v "${dep}") ]]; then
> +			log_host "no ${dep} for test ${tname}"
> +			return 1
> +		fi
> +	done
> +
> +	if ! python3 -c "import yaml" &>/dev/null; then
> +		log_host "no python3 yaml module for test ${tname}"
> +		return 1
> +	fi

[Severity: Low]
Should check_ns_guest_deps() check unshare, python3, and PyYAML inside
the guest instead of the host shell?

vm_start() overlays /root with TEST_HOME and vm_ssh() does not forward
VIRTUAL_ENV or PYTHONPATH.  When vmtest.sh runs from a virtualenv with
PyYAML, check_ns_guest_deps() passes on the host, but cli.py fails inside
the guest instead of skipping the ns_guest_* tests.

> +
> +	if [[ ! -r "${YNL_CLI}" ]] || [[ ! -r "${VSOCK_SPEC}" ]]; then
> +		log_host "no ynl cli or vsock spec for test ${tname}"
> +		return 1
> +	fi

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

[Severity: Low]
Should both check_ns_guest_deps() and setup_home() also check YNL_LIB,
and should setup_home() guard the copy on VSOCK_SPEC too?

cli.py imports lib from its own directory, so if YNL_LIB is missing the
ns_guest_* tests fail with ModuleNotFoundError instead of skipping.  In a
stripped tree where cli.py exists without Documentation/, setup_home()
also emits cp errors to stderr even when running non-guest tests.

[ ... ]

> +vm_ns_assign_g2h() {
> +	local ns=3D$1
> +	local nspid=3D$2
> +
> +	vm_ns_exec "${ns}" "${nspid}" "python3 /root/ynl/cli.py --no-schema \
> +		--spec /root/ynl/vsock.yaml --do dev-netns-set"
> +}
> +
> +vm_reset_g2h() {
> +	vm_ns_assign_g2h "init_ns" "" &>/dev/null
> +}

[Severity: Low]
Does vm_ns_assign_g2h() leak raw cli.py output into the KTAP stream?

cli.py --do prints the reply dictionary ({} or {'netns-id': ...}) to
stdout, which run_shared_vm_test() leaves attached to KTAP output.  Unlike
vm_reset_g2h(), neither vm_ns_assign_g2h() nor the direct cli.py call in
test_ns_guest_assign_g2h_netns_by_pid_ok() redirects or logs its output.

[ ... ]

> @@ -564,17 +730,33 @@ wait_for_listener()
>  	done
>  }
> =20
> -vm_wait_for_listener() {
> +# Runs in the guest's initial namespace when <nspid> is empty.
> +vm_ns_wait_for_listener() {
>  	local ns=3D$1
> -	local port=3D$2
> -	local protocol=3D$3
> +	local nspid=3D$2
> +	local port=3D$3
> +	local protocol=3D$4
> +	local nsenter=3D
> +	local args
> +
> +	[[ -n "${nspid}" ]] && nsenter=3D"nsenter -t ${nspid} -n"
> +	args=3D"${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}"
> =20
>  	vm_ssh "${ns}" <<EOF
>  $(declare -f wait_for_listener)
> -wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}
> +export -f wait_for_listener
> +${nsenter} bash -c "wait_for_listener ${args}"
>  EOF
>  }

[Severity: Medium]
Can vm_ns_wait_for_listener() fail to wait when the guest login shell is
not bash?

KERNEL_CMDLINE sets virtme_ssh_user=3D$USER, so vm_ssh() with a heredoc
runs $USER's login shell from /etc/passwd.  On dash, ash, or zsh,
export -f is rejected and the inner bash exits immediately without
waiting, which also regresses vm_wait_for_listener().

vm_ns_stop() has the same issue with its bash-only for ((...)) loop while
discarding stderr, so it can return before nspid exits.  Invoking bash
explicitly via vm_ssh (like host_wait_for_listener() does) avoids the
login-shell dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-vsock-gues=
t-ns-v9-0-6b4dce2b822a@meta.com?part=3D6
