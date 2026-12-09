Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782898;
	b=0cHdr+BqU/mzePGow0FAo8Z7u4TMdhqqaa7bheWJ/9IRLsV+hzD+FBVSPESMTNIL3iZa
	 47a5YrQ1imFPhanY8Nt2iWi2UG0Oxxs8Q3suO0zKKokFDWAv9VBZqp4iO7qmCTJAZtYPG
	 oQiOHnHdIQRQwP00rugwO321e/Ie2qaOpp+TU2Sdhv0dS3zs77tt2yFUxw0F8Uuz+xAxm
	 QaIxig8TuniMKxNzwszybRilfCQStjqtfLHyoYP0zIEGoDuVdcooH/5hpVzHmf6GMrKq5
	 PDvNUXBwTwZM+mDGjQ2UbPkYq9qYXPCuS0xjbno5BaA6FV2rIpRrOoVXCQZCd8iSraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782898;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2wcyb//iXFamOfqymIB4AIVWn9/gCSd+YOufXH9EElA=;
	b=KMC7zXX5PlFnSRoOrKWmytXOtNVDvtOBxDTyZHpS48QOy6vJj5FxQBANfSafTb71YkM1
	 Wgv7ppEoTXH/cpV2Jr4tYKklZVX7/Pq7Y/3x6jfMqN1qU/4F+Ked5xsk5TFiX3GhP/I72
	 v3zeT6HzUdHYhrrl9Omv7J1IuJ7lRHfgMSEoYQbG1XgeAKMDIY10XBmJLQpqypxD0PUUR
	 TJo0AHC7F8BuKhiGznaq63xm64wFVtXSZ+UbQH3m/5/Vw8vc7KKAmrXfIPuRkU8GzeXH9
	 tpLs8GHPpd9v2vddP0ydkGfqh+GxdxOLlQQuyVXTaR2PxUlMHxTxW7+s2p3J8Q0u1Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EACOf6p4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51747606A68A;
	Wed,  9 Dec 2026 02:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EACOf6p4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 872961F00A10;
	Wed,  9 Dec 2026 02:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782898;
	bh=2wcyb//iXFamOfqymIB4AIVWn9/gCSd+YOufXH9EElA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EACOf6p4RFh92yLwTs6NlMDuo14cBZR2ZEpBQ1zfygkPGwzNDDUsAWRRhOLtz9Szk
	 J+TDYxjIJUpHcX6G8NEQnvJN+euBf3rr7PS/FXC9+cmFCa2jdgzGmj7UUWBln31FjQ
	 W8FI0xeXkw9HbvLyN9+qG8H7wbZ0jNFvjQ70FQIgzBwQzooqL7PBUG6cSCsAYD+rEa
	 Ppm78IHd4nM7lgIzVbcHKbaKGV+FeWAz+d4CvJBt+IQ6J2SClfDv3xNQ/owhd+pXy5
	 9rZ5CVVXlq9aKdWT/9JqAuka908q8UxhBN+y4MXXy9bHezNj1H8YAHmNxUHLpe6G6+
	 BvgnD9QfIolGw==
Subject: Re: [PATCH net-next 3/3] selftests/vsock: use virtme-ng's ssh client
 on virtme-ng >= 1.41
From: netdev-bot+sashiko@kernel.org
To: bobbyeshleman@meta.com
Cc: sgarzare@redhat.com, shuah@kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com
Date: Wed, 09 Dec 2026 02:21:37 +0000
Message-ID: <179678289713.3148.8162912748310534509@kernel.org>
In-Reply-To: <20261207-vsock-vmtest-vng-v1-3-8eea9c753c97@meta.com>
References: <20261207-vsock-vmtest-vng-v1-3-8eea9c753c97@meta.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On virtme-ng >= 1.41 (when use_vng_ssh() is true),
  vm_wait_for_listener() in tools/testing/selftests/vsock/vmtest.sh used…

--

selftests/vsock: use virtme-ng's ssh client on virtme-ng >= 1.41

On virtme-ng >= 1.41, this patch makes vm_ssh() in vmtest.sh use
"vng --ssh-client" in place of its own ssh invocation and generated key.
vng --remote-cmd does not read stdin, so vm_wait_for_listener() now passes
its script as a command-line argument instead of a heredoc.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index ecc1206608615..e92a5a81539ae 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -255,6 +255,22 @@ vm_ssh() {
>  
>  	shift
>  
> +	if use_vng_ssh; then
> +		# ssh(1) consumes "--", but --remote-cmd would pass it to the
> +		# shell, so drop it.  --cwd overrides the implied --pwd.
> +		if [[ "${1}" == "--" ]]; then
> +			shift
> +		fi
> +
> +		HOME="${TEST_HOME}" ${ns_exec} vng \
> +			--ssh-client "${SSH_HOST_PORT}" \
> +			--ssh-tcp \
> +			--cwd /root \
> +			--remote-cmd "$*"
> +
> +		return $?
> +	fi
> +

[ ... ]

> @@ -601,10 +620,8 @@ vm_wait_for_listener() {
>  	local port=$2
>  	local protocol=$3
>  
> -	vm_ssh "${ns}" <<EOF
> -$(declare -f wait_for_listener)
> -wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}
> -EOF
> +	vm_ssh "${ns}" -- "$(declare -f wait_for_listener)
> +wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}"

[Severity: Medium]
How many rounds of shell parsing does this string get in the guest when
it goes through vng --remote-cmd?

The string now holds the full body of wait_for_listener(), and none of its
$ references are protected from further expansion:

	local port=$1
	local interval=$2
	local max_intervals=$3
	local protocol=$4
	...
	for i in $(seq "${max_intervals}"); do

With ssh(1) and a heredoc, the guest shell parsed the script exactly once.
As far as I recall, virtme-ng's ssh-client code wraps remote_cmd as
bash -c "<cmd>", escapes only the double quote characters, and hands that
to ssh. I can't confirm this from the kernel tree, so it depends on
virtme-ng internals.

If vng does wrap it that way, the guest login shell would expand every $
inside the double quotes before the inner bash runs. The inner bash would
then see:

	for i in ; do
	...
	done

That loop never iterates, so wait_for_listener() returns at once and
vm_wait_for_listener() stops waiting.

Callers such as vm_vsock_test() in server mode would then start the
host-side client without waiting for the guest listener. Tests that should
pass could fail now and then, and some negative or namespace tests could
pass for the wrong reason.

Could the quoting behaviour of --remote-cmd be confirmed, or could the
script be passed in a form that survives an extra expansion? Neither the
commit message nor the new comment in vm_ssh() describes how vng quotes
the command.

>  }
>  
>  host_wait_for_listener() {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-vsock-vmtest-vng-v1-0-8eea9c753c97%40meta.com
