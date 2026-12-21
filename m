Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813591;
	b=VorwDnhp+AOJFKcQuW1JAckJiJT05ZNZquzTdtNTDx7HW615N4mMAT0KqrnlGh/8E7SX
	 HsIW25bEsXRxL4RQs4xK6ZrB2lIOvWSy3nOEqxbNZzjl0rRS1bl1wcOizdblRp/QlcNhv
	 mBtSiQzD1Grcj7WMHnTM24HkxC1DQUNDvWJ107Ly8AxKo21Dlk9n0BlJLSeD0iwN/m14C
	 GS11cSkpG5LDZk271vUIyYAjzdJ20I7Zfi3BIyC+4DzGBI8zEL1FDCMeEHsfYmnrs02jj
	 fnHN7tNQOfV6RdRo3nLsh5dv4fweRK4Crxhve7zeOLmA0YmlhCATBDKBFMtarkeUzXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813591;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zh/bU7CSXJEaybWF9gS61yM3UGm4eFEGIqZrLPKg6zA=;
	b=ffuE2fWZXGvTG21bCkoTwAzCFr9nOsjOTn1OU6Z1w9b+C1IyiefH5lwcDx6/xH/C8b7P
	 8ZIp4y6mE3fjvLQz59+P5BVo85TGz5erTHuHzzv9T5+40GF2KL0QFl0cb5ffkqT74pDEa
	 2kY8UXa+GvcuiuOGiykhmao7Z1SANbnNssxfcTWVCTQcAIiNLGdXy0YqPW6odYJKgrNfn
	 r8fvqxNHhbI5HtKuPUfLh8b5hVkbmZh5HYEU6WWn2bzrrmAgq+HlbkyQyxjzUhcl7vZ0J
	 bQarnX28GIC2znW2/Sf9tLTtJphplC54bRgSS+9JpaCn5+7pfyMPTqP9bAjT/3Og1Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeqaUJi4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079DA606A31A;
	Mon, 21 Dec 2026 00:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeqaUJi4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07CF1F000D9;
	Mon, 21 Dec 2026 00:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813590;
	bh=zh/bU7CSXJEaybWF9gS61yM3UGm4eFEGIqZrLPKg6zA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FeqaUJi45drJjAwsT2jsrnA+z4Pe88Dz/OslYbUKNiAeskNIZUszItUmiyUch7H7E
	 dyirNGLhRM1sTgXL4L9Z5wp6iwMAWRls4u12+iEUMD9FP1vZPstzTKsDb2nadI6hbi
	 WnVyL/xSdBIuBCw/fpnDP0clFEwZleouFFaUquej9mOqBIuotLmjjQoTS5H09uzjwd
	 mM6cBTyVCJ+ZupVIP/VSGgsmhXvfP3wOGTGWWv9sqrG8fQO/EH4o0pDtXtONGXS5XS
	 Z406YBxWv2lh5+m5/IfiA64wXg/hMGmNkUVqIRwYRbvTbSyDfjcx/mMFapT2nllo2B
	 eDZD0n3WNwd9w==
Subject: Re: [PATCH net v3 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
From: netdev-bot+sashiko@kernel.org
To: ryosuke@ikotaslabs.com
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com,
 leonardi@redhat.com, niuxuewei.nxw@antgroup.com
Date: Mon, 21 Dec 2026 00:39:49 +0000
Message-ID: <179781358939.3147.17701276386241169164@kernel.org>
In-Reply-To: <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
References: <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/vsock/vsock_test.c, the test gates on cgroup
  memory limits that the queued data is never charged against.
- [Low] In check_large_queue() (tools/testing/vsock/vsock_test.c), the
  per-batch recheck `memory_available(QUEUE_MEMORY_MIN - sent)` (line…

--

vsock/test: add test for SOCK_STREAM queues over INT_MAX

This adds a vsock_test case that queues INT_MAX + 2 bytes on a client
loopback SOCK_STREAM socket. It then checks MSG_PEEK and the SIOCINQ
saturation behavior. The test is gated on /proc/meminfo and cgroup
memory limits. The patch also adds an optional run callback to struct
test_case so both sides can report a skip.

> diff --git a/tools/testing/vsock/vsock_test.c b/tools/testing/vsock/vsock_test.c
> index 10b9074fb87f7..8ac8cd2fcf038 100644
> --- a/tools/testing/vsock/vsock_test.c
> +++ b/tools/testing/vsock/vsock_test.c

[ ... ]

> @@ -2694,6 +2698,372 @@ static void test_so_inq_validation_client(const struct test_opts *opts)
>  	close(fd);
>  }
>  
> +/* Allow another GiB for skb overhead and other allocations. */
> +#define QUEUE_MEMORY_MIN	(3ULL << 30)
> +#define QUEUE_BATCH		(32U << 20)

[ ... ]

> +static bool check_large_queue(int tx, int rx)
> +{
> +	static const char buf[60 * 1024] = { 'A', 'B', 'C' };
> +	const unsigned int before = INT_MAX - 1;
> +	unsigned int sent = 0;

[ ... ]

> +	while (sent < before) {
> +		unsigned int goal = sent + min(before - sent, QUEUE_BATCH);
> +
> +		if (!memory_available(QUEUE_MEMORY_MIN - sent)) {
> +			fprintf(stderr, "Cannot confirm enough memory\n");
> +			return false;
> +		}

[Severity: Low]
Does this recheck account for the kernel memory used for each queued
byte?

The requirement goes down only by the number of payload bytes sent.
Each 60 KiB send becomes a virtio_transport_alloc_skb() skb with frag
pages, a kmalloc'd head and a struct sk_buff. These skbs are at or
above MAX_COLLAPSE_LEN, so the receiver's collapse path does not merge
them. They all stay queued until close.

After s bytes are sent, MemAvailable has dropped by roughly k * s with
k > 1, but the requirement has dropped only by s. The QUEUE_MEMORY_MIN
comment sets aside an extra GiB for skb overhead, but this formula
never lets that margin be used. The full GiB has to be available at
every batch.

Say MemAvailable or LowFree starts just above 3 GiB, or other activity
lowers MemAvailable during the fill. Could a later batch then fail this
check and print "Cannot confirm enough memory" after up to about 2 GiB
has already been queued?

The README added by this patch says:

    It skips if loopback or SIOCINQ is
    unavailable or if the client cannot confirm 3 GiB of available memory
    before filling the queue.

Should it also say that the skip can happen partway through the fill?

[ ... ]

> +static bool cgroup_matches(const char *root, const char *dir, bool v2)
> +{

[ ... ]

> +	f = cgroup_file(root, v2 ? "cgroup.type" : "cgroup.sane_behavior");
> +	if (f) {
> +		fclose(f);
> +		if (v2)
> +			return false;
> +	} else if (!v2 || errno != ENOENT) {
> +		return false;
> +	}

[ ... ]

> +static bool cgroup_has_room(const char *dir, bool v2, unsigned long long needed)
> +{

[ ... ]

> +	return !ret && limit >= usage && limit - usage >= needed;
> +}

[Severity: Medium]
Is the queued data ever charged to the memcg that this function checks?

virtio_transport_alloc_skb() allocates each TX skb with:

    skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);

There is no __GFP_ACCOUNT here. vsock_loopback_work() passes that same
skb to virtio_transport_recv_pkt(), which puts it on the receiver's
rx_queue.

Nothing in net/vmw_vsock calls sk_mem_charge(), sk_rmem_schedule() or
skb_set_owner_r(), and nothing touches sk_memcg. The only ownership
taken is skb_set_owner_w(), which counts against sk_wmem_alloc and not
the memcg.

If that is right, memory.current does not grow while the 2 GiB fills,
and memory.max or memory.high cannot limit it. The commit message says
the client checks for "3 GiB of headroom, including visible cgroup
limits". The cgroup part of that check does not seem to protect
against anything.

The cgroup check can still make the test skip on systems that have
plenty of global memory.

First, a memory.max or memory.high below about 3 GiB in the test's
cgroup or any ancestor causes a skip. CI runners, systemd slices and
containers often have limits like this.

Second, under a private cgroup namespace, the cgroup2 mount root is a
non-root cgroup, so it has a cgroup.type file. This is the default for
cgroup v2 containers. cgroup_matches() then returns false in the check
quoted above, so no mount matches. cgroup_available() returns false,
and the test always skips, even with no memory limit set.

The real exhaustion risk here is global kernel memory that no memcg
accounts for. Would the MemAvailable and LowFree check in
memory_available() be enough on its own?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217001330.2669971-1-ryosuke%40ikotaslabs.com
